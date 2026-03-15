import funkin.backend.system.framerate.Framerate;
import funkin.editors.charter.Charter;

var saveData = FlxG.save.data;

if(loadTime[0]) introLength = 0.001;

function onPlayerMiss(_) if(saveData.CNEAdjustablesOneMiss && !saveData.CNEAdjustablesPractice) health = 0;

function onCountdown(_) if(loadTime[0]) _.cancelled = true;

function onStartSong(){
    if(loadTime[0]){
        new FlxTimer().start(0.001, function(){
            var time = loadTime[1];

            Conductor.songPosition = time;

            for (strumLine in strumLines.members) strumLine.vocals.play(true, time);
            vocals.play(true, time);
            inst.play(true, time);

            for (strumLine in strumLines.members) for(notes in strumLine.notes) if(notes.strumTime <= loadTime[1]) notes.destroy();
            loadTime[0] = false;
        });
    }
}

function update(){
    if(saveData.CNEAdjustablesUsableOutside){
        if(FlxG.keys.justPressed.FOUR){
            saveData.CNEAdjustablesBotplay = !saveData.CNEAdjustablesBotplay;
        }
    }
    player.cpu = saveData.CNEAdjustablesBotplay;
    
    if(!inCutscene){
        if(FlxG.keys.justPressed.SHIFT){
            persistentUpdate = false;
            persistentDraw = true;
            if(FlxG.state is PlayState) paused = true;
            openSubState(new ModSubState('adjustables/AdjustablesState'));
        }

        if(!startingSong){
            if(FlxG.keys.justPressed.CONTROL){
                persistentUpdate = false;
                persistentDraw = true;
                paused = true;
                openSubState(new ModSubState('adjustables/SongSkipTime'));
            }
        }
    }
}

var usingExtraDebug:Bool = false;
var playbackSetting:Float = 1;
var scrollSpeedSetting:Float = 1;

function postUpdate(elapsed){
    if(saveData.CNEAdjustablesPractice){
        if(accuracyTxt.visible) accuracyTxt.visible = missesTxt.visible = false;
        scoreTxt.text = 'Practice Mode Enabled';
    } else if(!accuracyTxt.visible) accuracyTxt.visible = missesTxt.visible = true;

    if(saveData.CNEAdjustablesOneMiss) missesTxt.visible = false;

    if(playbackSetting != saveData.CNEAdjustablesPlayback){
        if(usingExtraDebug) return;
        FlxG.timeScale = playbackSetting = saveData.CNEAdjustablesPlayback;
    }

    if(saveData.CNEAdjustablesUsableOutside){
        if(FlxG.keys.pressed.THREE){
            usingExtraDebug = true;
            FlxG.timeScale = 10;
        } else if(FlxG.keys.justReleased.THREE){
            usingExtraDebug = false;
            FlxG.timeScale = saveData.CNEAdjustablesPlayback;
        }

        if(!inCutscene){
            if(!usingExtraDebug) if(FlxG.keys.justPressed.ONE || FlxG.keys.justPressed.TWO) saveData.CNEAdjustablesPlayback = FlxMath.bound(saveData.CNEAdjustablesPlayback + (FlxG.keys.justPressed.ONE ? -0.2 : 0.2), 0.1, 10);
            if(FlxG.keys.justPressed.FIVE) saveData.CNEAdjustablesPractice = !saveData.CNEAdjustablesPractice;

            if(FlxG.keys.justPressed.SEVEN && !PlayState.chartingMode) FlxG.switchState(new Charter(PlayState.SONG.meta.name, PlayState.difficulty, null, true));
        }

        if(FlxG.keys.justPressed.ONE || FlxG.keys.justPressed.TWO || FlxG.keys.justPressed.FOUR || FlxG.keys.justPressed.FIVE) if(saveData.CNEAdjustablesUsableOutside) Framerate.codenameBuildField.text = 'Adjustables Settings\nPlayback Rate: ' + saveData.CNEAdjustablesPlayback + '\nBotplay: ' + saveData.CNEAdjustablesBotplay + '\nPractice Mode: ' + saveData.CNEAdjustablesPractice;
    }
}

function onGameOver(_){
    if(saveData.CNEAdjustablesPractice || saveData.CNEAdjustablesIReset){
        _.cancelled = true;
        if(!saveData.CNEAdjustablesPractice){
            registerSmoothTransition();
            FlxG.resetState();
        }
    }
}

function postCreate(){
    if(saveData.CNEAdjustablesScrollType == 'const') for(strum in strumLines.members) for(no in strum.notes) no.scrollSpeed = saveData.CNEAdjustablesScroll;
    else {
        scrollSpeedNew = scrollSpeed * saveData.CNEAdjustablesScroll;
        for(strum in strumLines.members) for(no in strum.notes) no.scrollSpeed = scrollSpeedNew;
        scrollSpeedSetting = saveData.CNEAdjustablesScroll;
    }

    for(strum in strumLines?.members) strum.notes.limit = Flags.DEFAULT_NOTE_MS_LIMIT / saveData.CNEAdjustablesScroll;

    if(saveData.CNEAdjustablesMHud) for(i in [healthBar, healthBarBG, iconP1, iconP2, FlxG.camera]) i.visible = false;
    else if(!FlxG.camera.visible) for(i in [healthBar, healthBarBG, iconP1, iconP2, FlxG.camera]) i.visible = true;

    if(saveData.CNEAdjustablesUsableOutside) Framerate.codenameBuildField.text = 'Adjustables Settings\nPlayback Rate: ' + saveData.CNEAdjustablesPlayback + '\nBotplay: ' + saveData.CNEAdjustablesBotplay + '\nPractice Mode: ' + saveData.CNEAdjustablesPractice;
    else Framerate.codenameBuildField.text = Flags.VERSION_MESSAGE;
}

function onPlayerHit(_){
    _.healthGain = false;
    playerStrums.addHealth(0.023 * saveData.CNEAdjustablesHG);
}

function onPlayerMiss(_){
    _.healthGain = false;
    playerStrums.addHealth(((_.note.isSustainNote && Flags.SUSTAINS_AS_ONE_NOTE) ? -0.1425 : -0.0475) * saveData.CNEAdjustablesHL);
}

function onSubstateClose(_){
    if(saveData.CNEAdjustablesScrollType == 'const') for(strum in strumLines.members) for(no in strum.notes) no.scrollSpeed = saveData.CNEAdjustablesScroll;
    else {
        scrollSpeedNew = scrollSpeed * saveData.CNEAdjustablesScroll;
        for(strum in strumLines.members) for(no in strum.notes) no.scrollSpeed = scrollSpeedNew;
        scrollSpeedSetting = saveData.CNEAdjustablesScroll;
    }

    for(strum in strumLines?.members) strum.notes.limit = Flags.DEFAULT_NOTE_MS_LIMIT / saveData.CNEAdjustablesScroll;

    if(saveData.CNEAdjustablesMHud) for(i in [healthBar, healthBarBG, iconP1, iconP2, FlxG.camera]) i.visible = false;
    else if(!FlxG.camera.visible) for(i in [healthBar, healthBarBG, iconP1, iconP2, FlxG.camera]) i.visible = true;

    if(saveData.CNEAdjustablesUsableOutside) Framerate.codenameBuildField.text = 'Adjustables Settings\nPlayback Rate: ' + saveData.CNEAdjustablesPlayback + '\nBotplay: ' + saveData.CNEAdjustablesBotplay + '\nPractice Mode: ' + saveData.CNEAdjustablesPractice;
    else Framerate.codenameBuildField.text = Flags.VERSION_MESSAGE;
}

function destroy(){
    FlxG.timeScale = 1;
    Framerate.codenameBuildField.text = Flags.VERSION_MESSAGE;
}