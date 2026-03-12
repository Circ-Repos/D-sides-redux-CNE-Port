//import funkin.utils.CameraUtil;
import funkin.backend.system.Conductor;
import openfl.filters.ShaderFilter;
import openfl.display.BlendMode;
//import HSLColorSwap;
import funkin.backend.shaders.WiggleEffect;
import flixel.text.FlxTextAlign;
import flixel.text.FlxTextBorderStyle;
// import animate.FlxAnimateFrames;
// import animate.FlxAnimate;
//import funkin.scripting.PluginsManager;
import flixel.util.FlxStringUtil;
import flixel.text.FlxText;
importScript('data/scripts/updatedEvents'); //awesome sauce bru
var skipIntro:Bool = Options.lowMemoryMode;
//importScript('data/scripts/MiniModManager');
var black:FlxSprite;
//var grayscale = new HSLColorSwap();
//grayscale.saturation = -0.5;
var wave = new WiggleEffect();
wave.waveSpeed = 1.5;
if (!skipIntro) {
	wave.waveFrequency = 8;
	wave.waveAmplitude = 0.06125 * 1.25;
}
wave.effectType = [1];
var high_effectiveness:Float = 0;
var geeked:Bool = false;
var highamnt = 0.425;
var high = new CustomShader('high');
var bgCam = FlxCamera;
//var bambino:Character;
var cutscene:FunkinVideoSprite;
var cutscene2:FunkinVideoSprite;
function relayer(obj,layer){
	remove(obj,true);
	insert(layer,obj);
}
function makeStageSprite(x, y, name) {
	var sprite = new FlxSprite(x, y);
	sprite.setFrames(Paths.getSparrowAtlas('backgrounds/week2/week2evil'));
	sprite.animation.addByPrefix(name, name, 24, false);
	sprite.animation.play(name);
	sprite.antialiasing = Options.antialiaisng;
	return sprite;
}

public static var camOther:FlxCamera;

function create() {
	camOther = new FlxCamera();
    camOther.visible = true;
    camOther.alpha = 1;
	camOther.bgColor = 0;
    FlxG.cameras.add(camOther, false);
	if(!Options.lowMemoryMode){
		bgCam = new FlxCamera(0, 0, 1280, 720, 1);
		if (Options.gameplayShaders && Options.flashingMenu) {
				bgCam.filters = [
					new ShaderFilter(wave.shader),
					//new ShaderFilter(grayscale.shader),
					new ShaderFilter(high)
				];
		}
		FlxG.cameras.insert(bgCam,FlxG.cameras.list.indexOf(camGame),false);
		add(bgCam);

		camGame.bgColor = 0x0;
	}

	bgOld = new FlxSprite(-526, -318).setFrames(Paths.getSparrowAtlas('backgrounds/week2/week2'));
	bgOld.animation.addByPrefix('week2', 'week_22', 24, true);
	bgOld.animation.play('week2');
	bgOld.scale.set(1.2, 1.2);
	add(bgOld);

	bg = makeStageSprite(-514, -313, 'week_2monster');
	bg.animation.addByPrefix('evil', 'week_2darkmonster', 24, false);
	bg.scale.set(1.2, 1.2);
	bg.antialiasing = true;
	add(bg);

	if(!skipIntro){
		bgOld.camera = bgCam;
		bg.camera = bgCam;

		creatureFeature = new FlxSpriteGroup();
		//creatureFeature.zIndex = 999;
		add(creatureFeature);
		relayer(creatureFeature, 999);
		monsterPos = [
			[-550, 265],
			[-625, 200],
			[20, 700],
			[625, 750],
			[1300, 900],
			[1350, 450],
			[1500, -100]
		];
		for (i in 1...8) {
			var monster = makeStageSprite(0, 0, 'Monster' + i + '0');
			monster.animation.addByPrefix('idle', 'Monster' + i + '0', 24, true);
			monster.animation.addByPrefix('cheer', 'Monster' + i + 'Cheer', 24, false);
			monster.animation.play('idle');
			monster.scrollFactor.set(1.5, 1.2);
			monster.alpha = 0;
			monster.setPosition(monsterPos[i - 1][0], monsterPos[i - 1][1]);
			creatureFeature.add(monster);
		}

		black = new FlxSprite().makeGraphic(1280, 720, FlxColor.BLACK);
		black.camera = camHUD;
		black.scrollFactor.set();
		add(black);

	}

}

function snapCamToPos(x, y) {
	camFollow.setPosition(x, y);
	FlxG.camera.snapToTarget();
}
// function getCharCam(who:Character, whataxis:String){
// 	trace(who.getCameraPosition());
// }
function onCountdown(e) e.cancel();

function stepHit(){
	switch(curStep){
		case 71:
			FlxTween.tween(PlayState.instance.camGame.scroll, {x: dadCam[0]}, 5);
			FlxTween.tween(PlayState.instance.camFollow, {x: dadCam[0]}, 5);

		case 224:
			PlayState.instance.strumLines.members[0].characters[1].y += 150;
			PlayState.instance.strumLines.members[0].characters[1].alpha = 1;
			PlayState.instance.strumLines.members[0].characters[1].playAnim('intro');
		case 256:
			PlayState.instance.defaultCamZoom = 1.105;
			PlayState.instance.camZooming = true;
		case 288:
			
			dadCam = [325, 525];
			FlxTween.tween(camFollow, {x: 325}, 5);
			FlxTween.tween(FlxG.camera, {zoom: 1}, 5);
			PlayState.instance.defaultCamZoom = 1;
			boyfriend.danceInterval = 4;
		case 368:
			PlayState.instance.camZooming = false;

			FlxG.camera.zoom = 1.3;
			PlayState.instance.defaultCamZoom = 1.3;
			snapCamToPos(1250, 575, false);
			boyfriend.playAnim('singUP');
		case 372:
			snapCamToPos(200, 450);
		case 384:
			camIntro = false;
			PlayState.instance.camZooming = true;
			//isCameraOnForcedPos = false;
			//cameraSpeed = 0.5;
			dadCam[0] = 275;

			FlxTween.tween(PlayState.instance, {defaultHudZoom: 1}, 2);
		case 406:
			PlayState.instance.strumLines.members[0].characters[1].alpha = 0.001;
			PlayState.instance.strumLines.members[0].characters[0].visible = true;
			//FlxTween.tween(dadCam, {[0]: 135}, 2, {ease: FlxEase.circInOut});
		case 415:
			PlayState.instance.defaultCamZoom = 0.75;
			PlayState.instance.gf.danceInterval = 2;
			PlayState.instance.boyfriend.danceInterval = 2;
		case 1072:
			camGame.filters = [];

			var pos = Options.downScroll ? -200 : 200;
			for (i in [healthBar, healthBarBG, iconP1, iconP2])
				FlxTween.tween(i, {y: i.y + pos}, 1, {ease: FlxEase.backIn});
			var strum1X = 0;
			var strum2X = 0;
			for (notes in cpuStrums.notes) {
				FlxTween.tween(notes, {alpha: 0}, 0.6, {ease: FlxEase.backIn});
			}

			strum1X = StrumLine.calculateStartingXPos(0.5, 1, 1, 4);
			strum2X = StrumLine.calculateStartingXPos(0.5, 1, 1, 4);
			for(i in 0...4){ 
				FlxTween.tween(cpuStrums.members[i], {x: strum2X + (i * 113), alpha: 0}, 0.6, {ease: FlxEase.backIn});
				FlxTween.tween(playerStrums.members[i], {x: strum1X + (i * 113)}, 0.6, {ease: FlxEase.backIn});
			}
			wave.waveFrequency = 8;
			wave.waveSpeed = 4;
			FlxTween.tween(wave, {waveAmplitude: 0.06125 * 1.25}, 1);
			//FlxTween.tween(grayscale, {saturation: -0.25, lightness: 0.5}, 1);
			//isCameraOnForcedPos = true;
			PlayState.instance.camZooming = true;
			//camLock = true;
			//FlxTween.tween(camFollow, {x: gf.cameraOffset.x, y: gf.cameraOffset.y + 90}, 1, {ease: FlxEase.quartInOut});
			FlxTween.tween(PlayState.instance, {defaultCamZoom: 0.5}, 1, {ease: FlxEase.backIn});
		case 1087:
			geeked = true;
			highamnt = 0.25;
			PlayState.instance.camZoomingMult = 1.625;
			gf.danceInterval = 1;
			boyfriend.danceInterval = 1;
			FlxTween.cancelTweensOf(PlayState.instance, defaultCamZoom);
			FlxTween.tween(PlayState.instance, {defaultCamZoom: 0.625}, 0.25, {ease: FlxEase.circOut});
		
		
		case 1344:
			//camLock = false;
			highamnt = 0;

			FlxTween.tween(wave, {waveAmplitude: 0}, 1);
			//FlxTween.tween(grayscale, {saturation: 0, lightness: 0}, 1);
			//isCameraOnForcedPos = false;
			//cameraSpeed = 0.5;
			PlayState.instance.camZoomingMult = 1;
			geeked = false;
			gf.danceInterval = 2;
			boyfriend.danceInterval = 2;
		case 1353:
			var strum1X = 0;
			var strum2X = 0;
			strum1X = StrumLine.calculateStartingXPos(0.75, 1, 1, 4);
			strum2X = StrumLine.calculateStartingXPos(0.25, 1, 1, 4);
			for (notes in cpuStrums.notes) {
				FlxTween.tween(notes, {alpha: 1}, 0.6, {ease: FlxEase.circOut});
			}
			for(i in 0...4){ 
				FlxTween.tween(cpuStrums.members[i], {x: strum2X + (i * 113), alpha: 1}, 0.6, {ease: FlxEase.circOut});
				FlxTween.tween(playerStrums.members[i], {x: strum1X + (i * 113)}, 0.6, {ease: FlxEase.circOut});
			}
			
		case 1366:
			PlayState.instance.defaultCamZoom = 0.675;
			PlayState.instance.strumLines.members[3].characters[0].alpha = 1;
			PlayState.instance.strumLines.members[3].characters[0].x = 550;
			//PlayState.instance.strumLines.members[3].characters[0].y = 550;

			//550, -550
			//PlayState.instance.strumLines.members[3].characters[0].y = -550;
		case 1638:
			for(i in 0...4){ 
				FlxTween.tween(playerStrums.members[i], {alpha: 0}, 4, {ease: FlxEase.circOut});
			}
			//isCameraOnForcedPos = true;
			//camLock = true;
			//FlxTween.tween(PlayState.instance.camFollow, {x: gf.cameraOffset.x - 50, y: dadCam[1] - 50}, 8.5, {ease: FlxEase.quadInOut});
			FlxTween.tween(PlayState.instance, {defaultCamZoom: 0.6}, 8.5, {ease: FlxEase.quadInOut});

			for (i in creatureFeature.members)
				FlxTween.tween(i, {alpha: 0.9}, 12);
			//PlayState.instance.strumLines.members[3].characters[0].canDance = false;
			PlayState.instance.strumLines.members[3].characters[0].playAnim('intro', true, 'LOCK', true);
		case 1652:
			PlayState.instance.strumLines.members[3].characters[0].visible = false;
			// FlxTimer.wait(1.425, () -> {
			// 	bambino.visible = false;
			// });
		case 1700: 
			PlayState.instance.strumLines.members[3].characters[0].playAnim('intro', true);
		case 1820:
			//camLock = false;
			//getCharCam(gf,'x');
			FlxTween.tween(warning, {alpha: 1}, 2);
			FlxTween.tween(warningTxt, {alpha: 1}, 2);
		case 1888:
			FlxTween.tween(warning, {alpha: 0}, 2);
			FlxTween.tween(warningTxt, {alpha: 0}, 2);
		case 1870: //control dad here
			var strum1X = 0;
			var strum2X = 0;
			strum1X = StrumLine.calculateStartingXPos(0.75, 1, 1, 4);
			strum2X = StrumLine.calculateStartingXPos(0.5, 1, 1, 4);
			//FlxTween.tween(PlayState.instance.camFollow, {x: dadCam[0], y: dadCam[1]}, 1.5, {ease: FlxEase.quadInOut});

			for(i in 0...4){ 
				FlxTween.tween(cpuStrums.members[i], {x: strum2X + (i * 113)}, 0.6, {ease: FlxEase.circOut});
				FlxTween.tween(playerStrums.members[i], {x: strum1X + (i * 113)}, 0.6, {ease: FlxEase.circOut});
			}
			player.cpu = true; //DUDE THIS WORKED 1st TRY NO JOKE
			cpu.cpu = false; //this is funny
		case 1872:
			var camArray = [0,0];
			camArray = gfCam;
			FlxTween.tween(PlayState.instance, {defaultCamZoom: 0.5}, 1.5, {ease: FlxEase.quadInOut});
			
			//camLock = true;
			
		case 2080: //uncontrol dad
			player.cpu = false;
			cpu.cpu = true; //this is funny
		case 2086:
			dad.visible = false;
			// monsterAnims.revive();
			// monsterAnims.visible = true;
			// monsterAnims.playAnim('anim2');
			PlayState.instance.strumLines.members[0].characters[1].visible = true;
			PlayState.instance.strumLines.members[0].characters[1].alpha = 1;
			PlayState.instance.strumLines.members[0].characters[0].visible = false;
			PlayState.instance.strumLines.members[0].characters[1].playAnim('anim2', true, 'LOCK', false, 0);
			FlxTween.tween(PlayState.instance, {defaultCamZoom: 1.125}, 5.25, {ease: FlxEase.quadInOut});
			for (i in creatureFeature.members)
				FlxTween.tween(i, {alpha: 0}, 6);
			var strum1X = 0;
			var strum2X = 0;
			strum1X = StrumLine.calculateStartingXPos(0.75, 1, 1, 4);
			strum2X = StrumLine.calculateStartingXPos(0.25, 1, 1, 4);
			for(i in 0...4){ 
				//FlxTween.tween(cpuStrums.members[i], {x: strum2X + (i * 113)}, 0.6, {ease: FlxEase.circOut});
				FlxTween.tween(playerStrums.members[i], {x: strum1X + (i * 113)}, 0.6, {ease: FlxEase.circOut});
			}
			// FlxTimer.wait(3, () -> {
			// 	thoughtBubble.visible = true;
			// 	thoughtBubble.animation.play('bubble', true);
			// });
			new FlxTimer().start(3,function(t)
			{
				thoughtBubble.visible = true;
				thoughtBubble.animation.play('bubble', true);
			});
			new FlxTimer().start(5,function(t)
			{
				PlayState.instance.strumLines.members[1].characters[0].visible = false;
			});
			// FlxTimer.wait(5, ()->{
			// 	boyfriend.visible = false;
			// });
			FlxTween.tween(PlayState.instance.camFollow, {x: dadCam[0], y: dadCam[1]}, 1.5, {ease: FlxEase.quadInOut});

		case 2144:
			camFollow.y += 100;
			FlxTween.tween(camHUD, {alpha: 0}, 0.125);
			FlxTween.cancelTweensOf(PlayState.instance, defaultCamZoom);
			defaultCamZoom = 0.9;

			thoughtBubble.animation.play('pop', true);
			snapCamToPos(325, 450, true);
			new FlxTimer().start(0.5,function(t)
			{
			 	thoughtBubble.visible = false;
			 	thoughtBubble.kill();
			});
			// FlxTimer.wait(0.5, () -> {
			// 	thoughtBubble.visible = false;
			// 	thoughtBubble.kill();
			// });
		case 2170:
			snapCamToPos(1250, 635, true);
			PlayState.instance.strumLines.members[1].characters[0].visible = true;
			PlayState.instance.strumLines.members[1].characters[0].alpha = 1;
			
			//boyfriend.playAnimForDuration('hey', 0.6, true);
			PlayState.instance.strumLines.members[1].characters[0].playAnim('hey', true, 'SING', false, 0);
		case 2176:
			snapCamToPos(325, 525, true);
			PlayState.instance.strumLines.members[1].characters[0].alpha = 0;
			PlayState.instance.strumLines.members[1].characters[1].visible = true;
			PlayState.instance.strumLines.members[1].characters[1].alpha = 1;
		case 2218:
			snapCamToPos(1250, 635, true);
			camGame.zoom = 0.9;
			defaultCamZoom = 0.9;

			PlayState.instance.strumLines.members[1].characters[0].visible = false;
			PlayState.instance.strumLines.members[1].characters[1].visible = true;
			PlayState.instance.strumLines.members[1].characters[1].animation.play('blah', true);
		case 2232:
			snapCamToPos(325, 525, true);

			camGame.zoom = 0.7;
			defaultCamZoom = 0.7;
		case 2246:
			snapCamToPos(1250, 615, true);
			defaultCamZoom = 0.9;
			camGame.zoom = 0.9;
			camGame.zoom += 0.1;

			PlayState.instance.strumLines.members[1].characters[1].animation.play('laugh', true, 'LOCK', false, 0);
		case 2250:
			camGame.zoom += 0.1;

			PlayState.instance.strumLines.members[1].characters[1].animation.play('laugh', true, 'LOCK', false, 0);
		case 2254:
			snapCamToPos(325, 525, true);

			camGame.zoom = 0.8;
			defaultCamZoom = 0.8;
		case 2286:
			snapCamToPos(1250, 615, true);

			PlayState.instance.strumLines.members[1].characters[1].animation.play('taunt', true, 'LOCK', false,0);
		case 2296:
			snapCamToPos(325, 525, true);
			defaultCamZoom = 0.7;
			camGame.zoom = 0.7;
			PlayState.instance.strumLines.members[1].characters[0].alpha = 1;
			PlayState.instance.strumLines.members[1].characters[0].visible = true;

			PlayState.instance.strumLines.members[1].characters[1].visible = false;
		case 2272:
			FlxTween.tween(PlayState.instance, {defaultCamZoom: 0.8}, 4, {ease: FlxEase.quadInOut});
		case 2316:
			FlxTween.cancelTweensOf(PlayState.instance, defaultCamZoom);
			FlxG.camera.shake(0.005, 0.125);
			bgCam.shake(0.005, 0.125);
			defaultCamZoom = 1;
		case 2336:
			defaultCamZoom = 0.825;
			camFollow.x += 325;
			FlxG.camera.shake(0.005, 0.125);
			bgCam.shake(0.005, 0.125);

			black.camera = camOther;
			FlxTween.tween(black, {alpha: 1}, 1, {startDelay: 0.2});
			FlxTween.tween(PlayState.instance, {defaultCamZoom: 0.7}, 1.75, {ease: FlxEase.quadInOut, startDelay: 0.2});
		case 2364:
			camGame.filters = [new ShaderFilter(high)];
			camGame.zoom = 1;
			defaultCamZoom = 1;
			FlxTween.tween(camHUD, {alpha: 1}, 1);
			black.alpha = 0;
			//cutscene.play(); //cutscene video stuff
			PlayState.instance.strumLines.members[0].characters[1].alpha = 0;
			PlayState.instance.strumLines.members[0].characters[2].alpha = 1;

			PlayState.instance.strumLines.members[0].characters[1].visible = false;
			PlayState.instance.strumLines.members[0].characters[2].visible = true;
		case 2432:
			var strum1X = 0;
			var strum2X = 0;
			strum1X = StrumLine.calculateStartingXPos(0.5, 1, 1, 4);
			strum2X = StrumLine.calculateStartingXPos(-5, 1, 1, 4);
			for(i in 0...4){ 
				playerStrums.members[i].alpha = 1;
				FlxTween.tween(cpuStrums.members[i], {x: strum2X + (i * 113)}, 0.6, {ease: FlxEase.circOut});
				FlxTween.tween(playerStrums.members[i], {x: strum1X + (i * 113)}, 0.6, {ease: FlxEase.circOut});
			}
			isCameraOnForcedPos = false;
			defaultCamZoom = 0.625;
			camZoomingMult = 2.25;
			camHUD.alpha = 1;
			FlxG.camera.flash(FlxColor.WHITE, 1);
			black.alpha = 0;
			bg.animation.play('evil', true);
			snapCamToPos(gf.getCameraPosition(), true);
			PlayState.instance.strumLines.members[0].characters[0].visible = false;
			PlayState.instance.strumLines.members[1].characters[0].visible = false;
			PlayState.instance.strumLines.members[1].characters[1].visible = false;
			PlayState.instance.strumLines.members[2].characters[0].visible = false;

			PlayState.instance.strumLines.members[2].characters[1].alpha = 1;
			PlayState.instance.strumLines.members[0].characters[2].alpha = 1;
			PlayState.instance.strumLines.members[1].characters[2].alpha = 1;

			for (i in creatureFeature.members)
				i.visible = true;

			PlayState.instance.strumLines.members[0].characters[2].setPosition(0, FlxG.height);
			PlayState.instance.strumLines.members[1].characters[2].camera = camHUD;
			PlayState.instance.strumLines.members[0].characters[2].camera = camHUD;
			PlayState.instance.strumLines.members[1].characters[2].setPosition(0 - 200, FlxG.height);

			PlayState.instance.strumLines.members[1].characters[2].setPosition(825, FlxG.height);

			FlxTween.tween(PlayState.instance.strumLines.members[0].characters[2], {y: 90}, 1, {ease: FlxEase.circOut});
			FlxTween.tween(PlayState.instance.strumLines.members[1].characters[2], {y: 350}, 1, {startDelay: 1.625, ease: FlxEase.circOut});

			wave.waveFrequency = 8;
			wave.waveAmplitude = 0.06125 * 1.25;
			wave.waveSpeed = 2.5;
			geeked = true;
			highamnt = 0.425;

	}
}
/*


		modManager.queueFuncOnce(2218, (s, s2) -> {
			snapCamToPos(1250, 635, true);
			camGame.zoom = 0.9;
			defaultCamZoom = 0.9;

			boyfriend.visible = false;
			bfAnim.visible = true;
			bfAnim.animation.play('blah', true);
		});

		modManager.queueFuncOnce(2232, (s, s2) -> {
			snapCamToPos(325, 525);

			camGame.zoom = 0.7;
			defaultCamZoom = 0.7;
		});

		modManager.queueFuncOnce(2246, (s, s2) -> {
			snapCamToPos(1250, 615, true);
			defaultCamZoom = 0.9;
			camGame.zoom = 0.9;
			camGame.zoom += 0.1;

			bfAnim.animation.play('laugh', true);
		});
		modManager.queueFuncOnce(2250, (s, s2) -> {
			camGame.zoom += 0.1;

			bfAnim.animation.play('laugh', true);
		});
		modManager.queueFuncOnce(2254, (s, s2) -> {
			snapCamToPos(325, 525);

			camGame.zoom = 0.8;
			defaultCamZoom = 0.8;
		});

		modManager.queueFuncOnce(2286, (s, s2) -> {
			snapCamToPos(1250, 615, true);

			bfAnim.animation.play('taunt', true);
		});

		modManager.queueFuncOnce(2296, (s, s2) -> {
			snapCamToPos(325, 525);
			defaultCamZoom = 0.7;
			camGame.zoom = 0.7;
			boyfriend.visible = true;
			bfAnim.visible = false;
		});

		modManager.queueFuncOnce(2272, (s, s2) -> {
			FlxTween.tween(PlayState.instance, {defaultCamZoom: 0.8}, 4, {ease: FlxEase.quadInOut});
		});

		modManager.queueFuncOnce(2316, (s, s2) -> {
			FlxTween.cancelTweensOf(PlayState.instance, ['defaultCamZoom']);
			FlxG.camera.shake(0.005, 0.125);
			bgCam.shake(0.005, 0.125);
			defaultCamZoom = 1;
		});

		modManager.queueFuncOnce(2336, (s, s2) -> {
			defaultCamZoom = 0.825;
			camFollow.x += 325;
			FlxG.camera.shake(0.005, 0.125);
			bgCam.shake(0.005, 0.125);

			black.camera = camOther;
			FlxTween.tween(black, {alpha: 1}, 1, {startDelay: 0.2});
			FlxTween.tween(PlayState.instance, {defaultCamZoom: 0.7}, 1.75, {ease: FlxEase.quadInOut, startDelay: 0.2});
		});

		modManager.queueFuncOnce(2364, (s, s2) -> {
			camGame.filters = [new ShaderFilter(high)];
			camGame.zoom = 1;
			defaultCamZoom = 1;
			FlxTween.tween(camHUD, {alpha: 1}, 1);
			cutscene.play();

			monsterAnims.visible = false;
			dad.visible = true;

			FlxTimer.wait(0.5, monsterAnims.kill);

			changeCharacter('bf-monster-dark', 0);
			changeCharacter('monster-dark', 1);
			changeCharacter('gf-monster-dark', 2);
		});
*/
	// 	modManager.queueFuncOnce(2086, (s, s2) -> {

	// 	});

		// modManager.queueFuncOnce(1638, (s, s2) -> {
		// 	isCameraOnForcedPos = true;
		// 	FlxTween.tween(camFollow, {x: getCharacterCameraPos(gf).x - 50, y: getCharacterCameraPos(dad).y - 50}, 8.5, {ease: FlxEase.quadInOut});
		// 	FlxTween.tween(PlayState.instance, {defaultCamZoom: 0.6}, 8.5, {ease: FlxEase.quadInOut});

		// 	for (i in creatureFeature.members)
		// 		FlxTween.tween(i, {alpha: 0.9}, 12);
		// });

		// modManager.queueFuncOnce(1872, (s, s2) -> {
		// 	FlxTween.tween(camFollow, {x: getCharacterCameraPos(gf).x, y: getCharacterCameraPos(gf).y}, 1.5, {ease: FlxEase.quartOut});
		// 	FlxTween.tween(PlayState.instance, {defaultCamZoom: 0.5}, 1.5, {ease: FlxEase.quadInOut});
		// });


	// 	modManager.queueFuncOnce(2074, (s, s2) -> {
	// 		isCameraOnForcedPos = false;
	// 		defaultCamZoom = 0.7;
	// 	});

	// 	modManager.queueFuncOnce(2086, (s, s2) -> {
	// 		dad.visible = false;
	// 		monsterAnims.revive();
	// 		monsterAnims.visible = true;
	// 		monsterAnims.playAnim('anim2');

	// 		FlxTween.tween(PlayState.instance, {defaultCamZoom: 1.125}, 5.25, {ease: FlxEase.quadInOut});
	// 		for (i in creatureFeature.members)
	// 			FlxTween.tween(i, {alpha: 0}, 6);

	// 		FlxTimer.wait(3, () -> {
	// 			thoughtBubble.visible = true;
	// 			thoughtBubble.animation.play('bubble', true);
	// 		});

	// 		FlxTimer.wait(5, ()->{
	// 			boyfriend.visible = false;
	// 		});
	// 	});


var warningTxt;
var middleXPos = 415;

function postCreate() {
	PlayState.instance.strumLines.members[0].characters[2].alpha = PlayState.instance.strumLines.members[0].characters[1].alpha = PlayState.instance.strumLines.members[1].characters[2].alpha = PlayState.instance.strumLines.members[1].characters[1].alpha = PlayState.instance.strumLines.members[2].characters[1].alpha = 0;

	testCube = new FlxSprite(0,0); //was for testing the modchart
	testCube.makeGraphic(100,100,FlxColor.RED);
	testCube.camera = camHUD;
	testCube.screenCenter();
	//add(testCube);
	PlayState.instance.strumLines.members[0].characters[1].alpha = 0.0001;
	PlayState.instance.strumLines.members[3].characters[0].alpha = 0.0001;
	PlayState.instance.strumLines.members[0].characters[1].x = -62;
	PlayState.instance.strumLines.members[0].characters[1].y = 198;
	PlayState.instance.defaultHudZoom = 2;
	PlayState.instance.camHUD.zoom = 2;
	PlayState.instance.introLength = 0.5;
	warning = new FlxSprite().loadGraphic(Paths.image('cutscenes/monster/warn'));
	warning.camera = camOther;
	warning.scale.set(0.65,0.65);
	warning.updateHitbox();
	warning.screenCenter(FlxAxes.Y);
	warning.x = FlxG.width - warning.width - 20;
	warning.alpha = 0;
	add(warning);
	dadCam = [325, 525];
	bfCam = [995, 450];
	gfCam = [800, 450];
	warningTxt = new FlxText();
	warningTxt.setFormat(Paths.font('Pixim.otf'), 60, FlxColor.WHITE, FlxTextAlign.CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
	warningTxt.text = '0:00';
	warningTxt.camera = camOther;
	warningTxt.screenCenter(FlxAxes.Y);
	warningTxt.x = warning.x + (warning.width - warningTxt.width) / 2;
	warningTxt.alpha = 0;
	add(warningTxt);

	// bambino = new Character(550, -550, 'monsterlemon');
	// bambino.y -= bambino.height;
	// add(bambino);
	// playFields.members[2].autoPlayed = true;
	// playFields.members[2].playerControls = false;
	// playFields.members[2].owner = bambino;

	// setValue("alpha", 1, 2);
	// setValue("transformY", Options.downScroll ? 300 : -300, 2);
	// queueEase(1366, 1374, "alpha", 0, 'linear', 2);
	// queueEase(1366, 1374, "transformY", Options.downScroll ? 50 : -50, 'bounceOut');

	// queueEase(1366, 1374, "transformZ", -0.125, 'bounceOut');
	// queueEase(1366, 1374, "transformX", 145, 'bounceOut', 0);
	// queueEase(1366, 1374, "transformX", -145, 'bounceOut', 1);
	// queueEase(1366, 1374, "transformY", Options.downScroll ? 50 : -50, 'bounceOut');

	// queueEase(1606, 1622, "alpha", 1, 'linear', 2);
	// queueEase(1606, 1622, "transformX", 0, 'quartInOut');
	// queueEase(1606, 1622, "transformY", 0, 'quartInOut');
	// queueEase(1606, 1622, "transformZ", 0, 'quartInOut');


	// queueEase(1648, 1712, "alpha", 1, 'linear', 0);
	// queueEase(1872, 1888, "opponentSwap", 0.5, 'backIn');
	// queueEase(1872, 1888, "alpha", 0.2, 'backIn', 1);

	// queueEase(2080, 2140, "alpha", 1, 'linear', 1);

	// queueSet(2368, "alpha", 0, 0);
	// queueSet(2368, "alpha", 0, 1);
	// queueSet(2368, "opponentSwap", 0);

	// queueEase(2416, 2432, "opponentSwap", 0.5, 'quartInOut');
	// queueEase(2416, 2432, "alpha", 1, 'quartInOut', 1);

	if(!skipIntro){
		// bambino.camera = bgCam;

		// monsterAnims = new Character(-62, 198, 'monster-anims');
		// monsterAnims.visible = false;
		// monsterAnims.onAnimationFinish.add((name) -> {
		// 	monsterAnims.visible = false;
		// 	dad.visible = true;

		// 	FlxTimer.wait(0.5, monsterAnims.kill);
		// });
		// add(monsterAnims);
		gf.camera = bgCam;
		relayer(gf, 99);
		PlayState.instance.strumLines.members[1].characters[1].x = bf.x + 55;
		PlayState.instance.strumLines.members[1].characters[1].y = bf.y + 300 - 50;

		// bfAnim = new FlxSprite(boyfriendGroup.x + 55, boyfriendGroup.y + boyfriend.y - 150).setFrames(Paths.getSparrowAtlas('cutscenes/monster/BFAnims'));
		// bfAnim.animation.addByPrefix('taunt', 'BFCooCoo', 24, true);
		// bfAnim.animation.addByPrefix('laugh', 'BFLaugh', 24, true);
		// bfAnim.animation.addByPrefix('blah', 'BFBlah', 24, true);
		// bfAnim.animation.play('taunt');
		// bfAnim.visible = false;
		// add(bfAnim);

		thoughtBubble = new FlxSprite(500, 150).setFrames(Paths.getSparrowAtlas('cutscenes/monster/bubble'));
		thoughtBubble.animation.addByPrefix('bubble', 'bub', 24, false);
		thoughtBubble.animation.addByPrefix('pop', 'pop', 24, false);
		thoughtBubble.animation.play('bubble');
		thoughtBubble.visible = false;
		add(thoughtBubble);

		// cutscene = new FunkinVideoSprite();
		// cutscene.onFormat(() -> {
		// 	cutscene.camera = camOther;
		// 	cutscene.setGraphicSize(1290);
		// 	cutscene.updateHitbox();
		// });
		// cutscene.load(Paths.video('Chester'), [FunkinVideoSprite.muted]);
		// cutscene.onEnd(() -> {
		// 	camHUD.flash(FlxColor.RED, 2);
		// });
		// add(cutscene);

		// cutscene2 = new FunkinVideoSprite();
		// cutscene2.onFormat(() -> {
		// 	cutscene2.camera = camOther;
		// 	cutscene2.setGraphicSize(1290);
		// 	cutscene2.updateHitbox();
		// });
		// cutscene2.load(Paths.video('ChesterEnd'), [FunkinVideoSprite.muted]);
		// add(cutscene2);



		//if (Options.gameplayShaders && Options.flashingMenu)
		//new ShaderFilter(grayscale.shader),
		camGame.filters = [new ShaderFilter(wave.shader)];

		dad.visible = false;
		gf.danceInterval = 4;
		boyfriend.danceInterval = 4;

		//isCameraOnForcedPos = true;



	// 	setValue("tipsySpeed", 3);
	// 	queueEase(1072, 1088, "opponentSwap", 0.5, 'quartInOut');
	// 	queueEase(1072, 1088, "alpha", 1, 'quartInOut', 1);

	// 	if(ClientPrefs.modcharts)
	// 	{
	// 		queueEase(1072, 1088, "tipsy", 0.25, 'quartInOut');
		
	// 		modManager.queueFunc(1088 - 4, 1344 + 12, function(event, step) {
	// 			var prog = 0;
	// 			var inLen = 8;
	// 			var outLen = 12;

	// 			var localStep = step - (1088 - 4);
	// 			var endStep = 1344 - 1088;
	// 			if (localStep <= inLen) {
	// 				prog = localStep / inLen;
	// 			} else if (localStep >= endStep + outLen) {
	// 				prog = 0;
	// 			} else if (localStep >= endStep) {
	// 				prog = 1 - ((localStep - endStep) / outLen);
	// 			} else
	// 				prog = 1;

	// 			var s = FlxMath.fastSin(3.14 * (step / 4));
	// 			var c = FlxMath.fastCos(3.14 * (step / 4));

	// 			setValue("transformX", c * 45 * prog);
	// 			setValue("transformY", -Math.abs(s * 45 * prog));
	// 			setValue("confusion", c * (45 / 4) * prog);
	// 			setValue("flip", s * (0.125) * prog);
	// 			setValue("stretch", c * (0.25) * prog);
	// 			setValue("squish", s * (0.25 * 0.75) * prog);
	// 		});

	// 	}

	// 	queueEase(1344, 1360, "opponentSwap", 0, 'quartInOut');
	// 	queueEase(1344, 1360, "alpha", 0, 'quartInOut', 1);
	// 	queueEase(1344, 1360, "tipsy", 0, 'quartInOut');

	// 	if(ClientPrefs.modcharts)
	// 	{
	// 		queueEase(2416, 2432, "tipsy", 0.25, 'quartInOut');

	// 		modManager.queueFunc(2432 - 4, 2640 + 12, function(event, step) {
	// 			var prog = 0;
	// 			var inLen = 8;
	// 			var outLen = 12;

	// 			var localStep = step - (2432 - 4);
	// 			var endStep = 2640 - 2432;
	// 			if (localStep <= inLen) {
	// 				prog = localStep / inLen;
	// 			} else if (localStep >= endStep + outLen) {
	// 				prog = 0;
	// 			} else if (localStep >= endStep) {
	// 				prog = 1 - ((localStep - endStep) / outLen);
	// 			} else
	// 				prog = 1;

	// 			var s = FlxMath.fastSin(3.14 * (step / 4));
	// 			var c = FlxMath.fastCos(3.14 * (step / 4));

	// 			setValue("transformX", c * 45 * prog);
	// 			setValue("transformY", -Math.abs(s * 45 * prog));
	// 			setValue("confusion", c * (45 / 4) * prog);
	// 			setValue("flip", s * (0.125) * prog);
	// 			setValue("stretch", c * (0.25) * prog);
	// 			setValue("squish", s * (0.25 * 0.75) * prog);
	// 		});
	// 	}

	// 	addCharacterToList('bf-monster-dark', 0);
	// 	addCharacterToList('monster-dark', 1);
	// 	addCharacterToList('gf-monster-dark', 2);

	// } else {
	// 	defaultCamZoom = 0.75;
	// 	camZooming = true;
	// 	grayscale.saturation = 0;
	// }
	PlayState.instance.defaultCamZoom = 0.75;
	}
	
}
var camIntro = true;
var camLock = false;
function onSongStart() {
	if (!skipIntro) {
		camIntro = true;
		var time = 20;
		FlxTween.tween(FlxG.camera, {zoom: 1.3}, time);
		FlxTween.tween(camFollow, {x: dadCam[0] - 120, y: 500}, time/2, {startDelay: time/2});
		camFollow.x = (gfCam[0]);
		camFollow.y = (450);
		FlxTween.tween(black, {alpha: 0}, 22, {ease: FlxEase.quadInOut});
		FlxTween.tween(wave, {waveFrequency: 0, waveAmplitude: 0}, 17, {ease: FlxEase.quadInOut, startDelay: 8});
		camGame.filters = [new ShaderFilter(wave.shader), new ShaderFilter(high)];

		// FlxTween.tween(grayscale, {saturation: 0}, 17, {
		// 	ease: FlxEase.quadInOut,
		// 	startDelay: 8,
		// 	onComplete: () -> {
		// 		grayscale.saturation = 0;
		// 	}
		// });
	}
	if(skipIntro) camIntro = false;
}

var f = 1;

function beatHit() {
	if(skipIntro) return;

	if (geeked)
		high_effectiveness = highamnt;

	//bambino.onBeatHit(curBeat);

	if (camZoomingInterval == 1) {
		f *= -1;
		for (i in [camGame, bgCam]) {
			FlxTween.cancelTweensOf(i, ["angle"]);
			i.angle = f;
			FlxTween.tween(i, {angle: 0}, 0.2, {ease: FlxEase.circOut});
		}
	}
}

var timer = 0;
function postUpdate(elapsed:Float) {
	bgCam.scroll.x = FlxG.camera.scroll.x;
	bgCam.scroll.y = FlxG.camera.scroll.y;
	bgCam.angle = FlxG.camera.angle;
	bgCam.zoom = FlxG.camera.zoom;
	bgCam.x = FlxG.camera.x;
	bgCam.y = FlxG.camera.y;
	if (Options.camZoomOnBeat && camZooming) {
		var beat = Conductor.getBeats(camZoomingEvery, camZoomingInterval, camZoomingOffset);
		if (camZoomingLastBeat != beat) {
			camZoomingLastBeat = beat;
			if (useCamZoomMult) {
				if (camZoomingMult < maxCamZoomMult) camZoomingMult += camZoomingStrength;
			}
			else if (bgCam.zoom < maxCamZoom) {
				bgCam.zoom += camGameZoomMult * camZoomingStrength;
			}
		}
	}
	if (camZooming) {
		if (useCamZoomMult) {
			camZoomingMult = lerp(camZoomingMult, defaultZoom, camZoomLerp) - defaultZoom;
			bgCam.zoomMultiplier = camZoomingMult * camGameZoomMult + defaultZoom;
			camZoomingMult += defaultZoom;
		}
		bgCam.zoom = lerp(bgCam.zoom, defaultCamZoom, camGameZoomLerp);
	}
}
var fuck = 1;
var rhymeSteps = [1888, 1920, 2016, 2048];
var transformX = 0;
var transformY = 0;
var confusion = 0;
var flip = 0;
var stretch = 0.7;
var squish = 0.7;
//lerp them so smooth lore
var transformXlerp = 0;
var transformYlerp = 0;
var confusionlerp = 0;
var fliplerp = 1;
var stretchlerp = 0.7;
var squishlerp = 0.7;
function update(elapsed) {

	if(warningTxt.alpha > 0 && warningTxt != null)
	{
		var curTime:Float = Math.max(0, Conductor.songPosition - Options.songOffset);
		var songCalc:Float = (156000 - curTime);
		var secondsTotal:Int = Math.floor(songCalc / 1000);
		if (secondsTotal < 0) secondsTotal = 0;


		warningTxt.text = FlxStringUtil.formatTime(secondsTotal, false);
		warningTxt.x = warning.x + (warning.width - warningTxt.width) / 2;
	}
	
	if(skipIntro) return;

	wave.update(elapsed);
	high_effectiveness = FlxMath.lerp(high_effectiveness, geeked ? 0.1 : 0, FlxMath.bound(elapsed * 3, 0, 1));

	timer += elapsed;
	high.iTime = timer;
	high.effectiveness = high_effectiveness;

	// for (i in playFields.members[2].members) {
	// 	i.rgbShader.setColors([0xFFfe600, FlxColor.WHITE, 0xFF7d6919]);
	// }

	if (Options.flashingMenu) {
	for (i in rhymeSteps) {
		for (j in [i, i + 4]) {
			if(curStep == i){
				fuck *= -1;
				camGame.zoom += 0.025;
				for (h in [bgCam, camGame, camHUD]) {
					h.angle = 2 * fuck;
					FlxTween.cancelTweensOf(h);
					FlxTween.tween(h, {angle: 0}, 0.75, {ease: FlxEase.quadOut});
				}

				for (i in creatureFeature.members) {
					i.animation.play('cheer', true);
					i.animation.finishCallback = () -> {
						i.animation.play('idle', true);
						i.animation.finishCallback = null;
					}
				}
			}
		}
	}
	//modManager.queueEase(1072, 1088, "tipsy", 0.25, 'quartInOut');

	if(curStep > 1084 && curStep < 1352) {
			var step = curStep;
			var prog = 0;
			var inLen = 8;
			var outLen = 12;

			var localStep = step - (1088 - 4);
			var endStep = 1344 - 1088;
			if (localStep <= inLen) {
				prog = localStep / inLen;
			} else if (localStep >= endStep + outLen) {
				prog = 0;
			} else if (localStep >= endStep) {
				prog = 1 - ((localStep - endStep) / outLen);
			} else prog = 1;

			var s = FlxMath.fastSin(3.14 * (step / 4));
			var c = FlxMath.fastCos(3.14 * (step / 4));

			var transformXTarget = c * 45 * prog;
			var transformYTarget = -Math.abs(s * 45 * prog);
			var confusionTarget = c * (45 / 4) * prog;
			var flipTarget = s * 0.125 * prog;
			var stretchTarget = c * 0.25 * prog;
			var squishTarget = s * 0.25 * prog;

			var t = Math.min(elapsed * 64, 1);

			transformXlerp = lerp(transformXlerp, transformXTarget, t);
			transformYlerp = lerp(transformYlerp, transformYTarget + 50, t);
			confusionlerp = lerp(confusionlerp, confusionTarget, t);
			fliplerp = lerp(fliplerp, flipTarget, t);
			stretchlerp = lerp(stretchlerp, stretchTarget, t);
			squishlerp = lerp(squishlerp, squishTarget, t);

			for(i in 0...4){ 
				var offsetX = fliplerp*i * 113;
				playerStrums.members[i].x = transformXlerp + 415 + i * 113 + offsetX;
				playerStrums.members[i].y = transformYlerp;
				playerStrums.members[i].angle = confusionlerp;
				playerStrums.members[i].noteAngle = confusionlerp;
				playerStrums.members[i].scale.x = 0.7 + stretchlerp;
				playerStrums.members[i].scale.y = 0.7 + squishlerp;
			}
			for (notes in player.notes){
				var baseX = notes.x;
				var baseY = notes.y;
				notes.x = baseX + transformXlerp;
				notes.y = baseY + transformYlerp;
				notes.scale.x = 0.7 + stretchlerp;
				notes.scale.y = 0.7 + squishlerp;
				notes.angle = confusionlerp;

			}
		}
	//if(curStep < 2416 && curStep > 2432) tipsy = 0.25 //num tween it later
	if(curStep > 2428 && curStep < 2652){
		var prog = 0;
		var inLen = 8;
		var outLen = 12;
		var step = curStep;
		var localStep = step - (2432 - 4);
		var endStep = 2640 - 2432;
		if (localStep <= inLen) {
			prog = localStep / inLen;
		} else if (localStep >= endStep + outLen) {
			prog = 0;
		} else if (localStep >= endStep) {
			prog = 1 - ((localStep - endStep) / outLen);
		} else
			prog = 1;

		var s = FlxMath.fastSin(3.14 * (step / 4));
		var c = FlxMath.fastCos(3.14 * (step / 4));


		var s = FlxMath.fastSin(3.14 * (step / 4));
		var c = FlxMath.fastCos(3.14 * (step / 4));


	// 			setValue("transformX", c * 45 * prog);
	// 			setValue("transformY", -Math.abs(s * 45 * prog));
	// 			setValue("confusion", c * (45 / 4) * prog);
	// 			setValue("flip", s * (0.125) * prog);
	// 			setValue("stretch", c * (0.25) * prog);
	// 			setValue("squish", s * (0.25 * 0.75) * prog);

		var transformXTarget = c * 45 * prog;
		var transformYTarget = -Math.abs(s * 45 * prog);
		var confusionTarget = c * (45 / 4) * prog;
		var flipTarget = s * (0.125) * prog;
		var stretchTarget = c * (0.25) * prog;
		var squishTarget = s * (0.25 * 0.75) * prog;

		var t = Math.min(elapsed * 64, 1);

		transformXlerp = lerp(transformXlerp, transformXTarget, t);
		transformYlerp = lerp(transformYlerp, transformYTarget + 50, t);
		confusionlerp = lerp(confusionlerp, confusionTarget, t);
		fliplerp = lerp(fliplerp, flipTarget, t);
		stretchlerp = lerp(stretchlerp, stretchTarget, t);
		squishlerp = lerp(squishlerp, squishTarget, t);

		for(i in 0...4){ 
			var offsetX = fliplerp*i * 113;
			playerStrums.members[i].x = transformXlerp + 415 + i * 113 + offsetX;
			playerStrums.members[i].y = transformYlerp;
			playerStrums.members[i].angle = confusionlerp;
			playerStrums.members[i].noteAngle = confusionlerp;
			playerStrums.members[i].scale.x = 0.7 + stretchlerp;
			playerStrums.members[i].scale.y = 0.7 + squishlerp;
		}
		for (notes in player.notes){
			var baseX = notes.x;
			var baseY = notes.y;
			notes.x = baseX + transformXlerp;
			notes.y = baseY + transformYlerp;
			notes.scale.x = 0.7 + stretchlerp;
			notes.scale.y = 0.7 + squishlerp;
			notes.angle = confusionlerp;

		}
	}
			// 		queueEase(2416, 2432, "tipsy", 0.25, 'quartInOut');

	// 		modManager.queueFunc(2432 - 4, 2640 + 12, function(event, step) {
	// 			var prog = 0;
	// 			var inLen = 8;
	// 			var outLen = 12;

	// 			var localStep = step - (2432 - 4);
	// 			var endStep = 2640 - 2432;
	// 			if (localStep <= inLen) {
	// 				prog = localStep / inLen;
	// 			} else if (localStep >= endStep + outLen) {
	// 				prog = 0;
	// 			} else if (localStep >= endStep) {
	// 				prog = 1 - ((localStep - endStep) / outLen);
	// 			} else
	// 				prog = 1;

	// 			var s = FlxMath.fastSin(3.14 * (step / 4));
	// 			var c = FlxMath.fastCos(3.14 * (step / 4));

	// 			setValue("transformX", c * 45 * prog);
	// 			setValue("transformY", -Math.abs(s * 45 * prog));
	// 			setValue("confusion", c * (45 / 4) * prog);
	// 			setValue("flip", s * (0.125) * prog);
	// 			setValue("stretch", c * (0.25) * prog);
	// 			setValue("squish", s * (0.25 * 0.75) * prog);
	// 		});
	}
}

// function onSpawnNotePost(note) {
// 	if (note.lane == 2)
// 		note.rgbShader.setColors([0xFFfe600, FlxColor.WHITE, 0xFF7d6919]);
// }

function coolEvent(eventName, value1, value2) {
	if (eventName == 'Song Events') {
		switch (value1) {
			case 'Evil Swirl':
				var time = (Conductor.stepCrotchet / 1000) * 16;

				camGame.filters = [];
				wave.waveSpeed = 5;

				FlxTween.tween(wave, {waveFrequency: 20, waveAmplitude: 0.125 / 4}, time, {ease: FlxEase.quadInOut});
				//FlxTween.tween(grayscale, {saturation: -0.5, lightness: -0.125}, time, {ease: FlxEase.quadOut});
				FlxTween.num(defaultCamZoom, 0.65, time, {
					ease: FlxEase.quadOut,
					onUpdate: (t) -> {
						defaultCamZoom = t.value;
					}
				});
		}
	}
	if (eventName == 'Middle Camera') {
		switch (value1) {
			case 'on':
				gf.danceInterval = 1;
				defaultCamZoom = 0.47;
				camZoomingInterval = 1;
				camZoomingMult = 1.5;
				for (m in [playHUD.healthBar, playHUD.iconP1, playHUD.iconP2, playHUD.scoreTxt])
					FlxTween.tween(m, {y: m.y + 200}, 1, {ease: FlxEase.quadIn});
				for (m in [playHUD.timeBar, playHUD.timeTxt])
					FlxTween.tween(m, {y: m.y - 100}, 1, {ease: FlxEase.quadIn});

			case 'off':
				defaultCamZoom = 0.7;
		}
	}
}

var gameovervoiceline:FlxSound;
function deathAnimStart() {
		FlxTween.tween(FlxG.sound.music, {volume: 0.5}, 0.2);
	FlxTimer.wait(0.2, () -> {
		gameovervoiceline = FlxG.sound.play(Paths.sound('gameoverlines/chester/chester_line_' + FlxG.random.int(1, 11)));
		gameovervoiceline.play();
		gameovervoiceline.onComplete = end_voiceline;
	});
}

function onGameOverCancel()
{
	if(gameovervoiceline != null)
		gameovervoiceline.stop();
	
	FlxTween.cancelTweensOf(FlxG.sound.music);
	FlxG.sound.music.volume = 1;

	return ScriptConstants.CONTINUE_FUNC;
}

function end_voiceline() {
	FlxTween.tween(FlxG.sound.music, {volume: 1}, 0.2);
}
