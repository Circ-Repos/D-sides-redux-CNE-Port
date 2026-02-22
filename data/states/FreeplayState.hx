function postCreate(){
    text = new FunkinText(5, FlxG.height + 10, 1280, 'Press [SHIFT] to Enter\nAdjustables Menu', 20, false);
    insert(30, text);

    blockout = new FlxSprite(0, FlxG.height).makeSolid(290, 60, FlxColor.BLACK);
    blockout.alpha = 0.6;    
    insert(29, blockout);

    for(i in [text, blockout]) FlxTween.tween(i, {y: i.y - 60}, 2, {ease: FlxEase.expoOut, startDelay: 2});
}

function update(){
    if(FlxG.keys.justPressed.SHIFT){
        persistentUpdate = false;
        persistentDraw = true;
        openSubState(new ModSubState('adjustables/AdjustablesState'));
    }
}