public static var loadTime:Array = [false, 0];

function new(){
    //D-Sides
	FlxG.save.data.completedSongs = [];
	for(i in ['tutorial', 'bopeebo', 'fresh', 'dad-battle', 'spookeez', 'south', 'ghastly', 'monster', 'pico', 'philly-nice', 'blammed', 'darnell', 'improbable-outset', 'boom-bash', 'foolhardy', 'dusk', 'accelerant', 'and', 'dguy', 'lore', 'performance', 'try-harder', 'endless', 'milk','execution', 'soretro'])
		FlxG.save.data.completedSongs.push(i);


	FlxG.save.data.completedMenuShit.set('funky', true); 
	FlxG.save.data.completedMenuShit.set('main', true);
	FlxG.save.data.completedMenuShit.set('story', true);
	FlxG.save.data.completedMenuShit.set('freeplay', true);
	FlxG.save.data.completedMenuShit.set('credits', true);
	FlxG.save.data.completedMenuShit.set('gallery', true);

	FlxG.save.data.charClicks = 0;

	FlxG.save.data.trophyData = [];

	// 2% each
	FlxG.save.data.trophyCompletion = new StringMap();
	FlxG.save.data.trophyCompletion.set('pico', true);
	FlxG.save.data.trophyCompletion.set('bf', true);
	FlxG.save.data.trophyCompletion.set('gf', true);
	FlxG.save.data.trophyCompletion.set('chester', true);
	FlxG.save.data.trophyCompletion.set('god', true);
	FlxG.save.data.trophyCompletion.set('bronce', true);
	FlxG.save.data.trophyCompletion.set('silver', true);
	FlxG.save.data.trophyCompletion.set('gold', true);
	FlxG.save.data.trophyCompletion.set('diamond', true);
	FlxG.save.data.trophyCompletion.set('god', true);


	FlxG.save.data.freeplayCur = 0;
	FlxG.save.data.freeplaySec = 0;
	FlxG.save.data.execution = true;
	FlxG.save.data.unlockedHim = true;
	FlxG.save.data.loadingChoice = 'greenfriend';
	FlxG.save.data.loading = false;
	FlxG.save.data.completionPercent = 100;

	///DEBUG
	FlxG.save.data.CNEAdjustablesPlayback ??= 1;
    FlxG.save.data.CNEAdjustablesScroll ??= 1;
    FlxG.save.data.CNEAdjustablesScrollType ??= 'multi';
    FlxG.save.data.CNEAdjustablesHG ??= 1;
    FlxG.save.data.CNEAdjustablesHL ??= 1;
    FlxG.save.data.CNEAdjustablesOneMiss ??= false;
    FlxG.save.data.CNEAdjustablesPractice ??= false;
    FlxG.save.data.CNEAdjustablesIReset ??= false;
    FlxG.save.data.CNEAdjustablesBotplay ??= false;
    FlxG.save.data.CNEAdjustablesUsableOutside ??= false;
    FlxG.save.data.CNEAdjustablesMHud ??= false;

}

