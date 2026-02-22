function postCreate(){
    text = new FunkinText(5, FlxG.height + 10, 1280, 'Press [SHIFT] to Enter\nAdjustables Menu', 20, false);
    add(text);
    
    FlxTween.tween(text, {y: text.y - 60}, 2, {ease: FlxEase.expoOut, startDelay: 2});
}

function update(){
    if(FlxG.keys.justPressed.SHIFT){
        persistentUpdate = false;
        persistentDraw = true;
        openSubState(new ModSubState('adjustables/AdjustablesState'));
    }
}