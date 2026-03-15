function postCreate(){
    healthBarBG.loadGraphic(Paths.image('game/healthBarOverlay'));
    healthBarBG.offset.x = 5;
    healthBarBG.offset.y = 10;
    remove(healthBarBG, true);
    insert(members.indexOf(healthBar) + 1, healthBarBG);


	healthBar.numDivisions = 1000;
    
}
function onNoteHit(e) if (e.ratingPrefix == 'game/score/') {
	e.numScale *= 0.9;
	e.ratingScale *= 0.9;
}
function onPostNoteHit(e) comboGroup.cameras = [camHUD];
var lerpHealth = 1;
function postUpdate(elapsed:Float) {
	lerpHealth = lerp(lerpHealth, health, 0.15);
	healthBar.value = FlxMath.roundDecimal(lerpHealth, 3);
}
function onCountdown(e) if (e.scale == 0.6) e.scale = 1;

function onPostCountdown(e) {
	var spr = e.sprite;
	if (spr != null) spr.camera = camHUD;

	// prevents tweening the y  - Nex
	var props = e.spriteTween?._propertyInfos;
	if (props != null) for (info in props)
		if (info.field == "y") e.spriteTween._propertyInfos.remove(info);
}