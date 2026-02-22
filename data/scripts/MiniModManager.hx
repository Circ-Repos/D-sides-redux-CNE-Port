// --- MODIFIERS STATE ---
var mods = {
    transformX: 0.0,
    transformY: 0.0,
    rotate: 0.0,
    confusion: 0.0,
    scaleX: 0.0,
    scaleY: 0.0,
    drunk: 0.0,
    beat: 0.0,
    alpha: 1.0,
    reverse: 0.0,
    flip: 0.0
};

// --- DEFAULT NOTE DATA (flattened for performance) ---
var defaultX:Array<Float> = [];
var defaultY:Array<Float> = [];
var defaultAngle:Array<Float> = [];
var defaultScaleX:Array<Float> = [];
var defaultScaleY:Array<Float> = [];

// --- EVENT QUEUES ---
var easeEvents:Array<{start:Int, end:Int, mod:String, target:Float, ease:String, started:Bool, startValue:Float}> = [];
var queueSetEvents:Array<{step:Int, mod:String, value:Float, executed:Bool}> = [];
var queuedOnce:Array<{step:Int, func:Void->Void, executed:Bool}> = [];

// --- PRECOMPUTED SIN CACHE FOR DRUNK MOD ---
var precomputedSin:Array<Float> = [];

// --- STORE BASE NOTE POSITIONS ---
function storeDefaults() {
    defaultX = [];
    defaultY = [];
    defaultAngle = [];
    defaultScaleX = [];
    defaultScaleY = [];
    precomputedSin = [];

    var i = 0;
    for (strum in strumLines.members) {
        for (note in strum.notes) {
            if (note == null) continue;

            defaultX.push(note.x);
            defaultY.push(note.y);
            defaultAngle.push(note.angle);
            defaultScaleX.push(note.scale.x);
            defaultScaleY.push(note.scale.y);

            precomputedSin.push(Math.sin(i)); // precompute per-note sin for drunk
            i++;
        }
    }
}

// --- SET / GET VALUE ---
public function setValue(name:String, value:Float) {
    switch(name) {
        case "transformX": mods.transformX = value;
        case "transformY": mods.transformY = value;
        case "rotate": mods.rotate = value;
        case "confusion": mods.confusion = value;
        case "scaleX": mods.scaleX = value;
        case "scaleY": mods.scaleY = value;
        case "drunk": mods.drunk = value;
        case "beat": mods.beat = value;
        case "alpha": mods.alpha = value;
        case "reverse": mods.reverse = value;
        case "flip": mods.flip = value;
        default: trace("Unknown mod: " + name);
    }
}

public function getValue(name:String):Float {
    switch(name) {
        case "transformX": return mods.transformX;
        case "transformY": return mods.transformY;
        case "rotate": return mods.rotate;
        case "confusion": return mods.confusion;
        case "scaleX": return mods.scaleX;
        case "scaleY": return mods.scaleY;
        case "drunk": return mods.drunk;
        case "beat": return mods.beat;
        case "alpha": return mods.alpha;
        case "reverse": return mods.reverse;
        case "flip": return mods.flip;
        default: return 0;
    }
}

// --- QUEUE FUNCTIONS ---
public function queueSet(step:Int, mod:String, value:Float) {
    queueSetEvents.push({step: step, mod: mod, value: value, executed: false});
}

public function queueEase(startStep:Int, endStep:Int, mod:String, target:Float, ease:String) {
    easeEvents.push({start: startStep, end: endStep, mod: mod, target: target, ease: ease, started: false, startValue: 0});
}

public function queueFuncOnce(step:Int, func:Void->Void) {
    queuedOnce.push({step: step, func: func, executed: false});
}

// --- EASING ---
public function applyEase(t:Float, type:String):Float {
    switch(type) {
        case "linear": return t;
        case "quadIn": return t*t;
        case "quadOut": return 1 - (1-t)*(1-t);
        case "quadInOut": return t<0.5 ? 2*t*t : 1-Math.pow(-2*t+2,2)/2;
        case "quartInOut": return t<0.5 ? 8*Math.pow(t,4) : 1-Math.pow(-2*t+2,4)/2;
        default: return t;
    }
}

// --- STEP HIT PROCESSOR ---
function stepHit() {
    // Process queueSet
    for (event in queueSetEvents) {
        if (!event.executed && curStep >= event.step) {
            setValue(event.mod, event.value);
            event.executed = true;
        }
    }
    queueSetEvents = queueSetEvents.filter(function(e) return !e.executed);

    // Process queueEase
    for (event in easeEvents) {
        if (curStep < event.start) continue;

        if (!event.started) {
            event.started = true;
            event.startValue = getValue(event.mod);
        }

        var duration = Math.max(1, event.end - event.start);
        var t = (curStep - event.start) / duration;

        if (t >= 1) {
            setValue(event.mod, event.target);
            event.started = true;
            continue;
        }

        t = Math.max(0, Math.min(1,t));
        var eased = applyEase(t, event.ease);
        var value = event.startValue + (event.target - event.startValue) * eased;
        setValue(event.mod, value);
    }
    easeEvents = easeEvents.filter(function(e) return curStep < e.end);

    // Process queuedOnce
    for (event in queuedOnce) {
        if (!event.executed && curStep >= event.step) {
            event.executed = true;
            event.func();
        }
    }
    queuedOnce = queuedOnce.filter(function(e) return !e.executed);
}

// --- POST UPDATE NOTE PROCESSING (FAST) ---
function postUpdate(elapsed:Float) {
    var tX = mods.transformX;
    var tY = mods.transformY;
    var rotate = mods.rotate;
    var confusion = mods.confusion;
    var scaleX = mods.scaleX;
    var scaleY = mods.scaleY;
    var drunk = mods.drunk;
    var beat = mods.beat;
    var alpha = mods.alpha;
    var reverse = mods.reverse;

    var drunkSinBase = Math.sin(curStep / 4);
    var beatSinBase = Math.sin(curBeat * Math.PI);

    var i = 0;
    for (strum in strumLines.members) {
        for (note in strum.notes) {
            if (note == null) continue;

            var baseX = if (i < defaultX.length) defaultX[i] else 0;
            var baseY = if (i < defaultY.length) defaultY[i] else 0;
            var baseAngle = if (i < defaultAngle.length) defaultAngle[i] else 0;
            var baseScaleX = if (i < defaultScaleX.length) defaultScaleX[i] else 1;
            var baseScaleY = if (i < defaultScaleY.length) defaultScaleY[i] else 1;

            // Apply mods
            var x = baseX + tX + (drunk != 0 ? (drunkSinBase + precomputedSin[i]) * 50 * drunk : 0);
            var y = baseY + tY + (beat != 0 ? beatSinBase * 20 * beat : 0);
            if (reverse > 0) y = FlxG.height - y;

            note.x = x;
            note.y = y;
            note.angle = baseAngle + rotate + confusion * curStep;
            note.scale.x = baseScaleX + scaleX;
            note.scale.y = baseScaleY + scaleY;
            note.alpha = alpha;

            i++;
        }
    }
}