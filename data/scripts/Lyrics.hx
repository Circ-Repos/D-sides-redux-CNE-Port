import haxe.Json;
import funkin.backend.system.Conductor;
import flixel.text.FlxText;
import flixel.text.FlxTextAlign;
import flixel.text.FlxTextBorderStyle;

var songName = PlayState.SONG.meta.name;
var jsonPath = Paths.json('lyrics/' + songName + "lyrics");
json = Json.parse(Assets.getText(jsonPath));
var lyricalCam:FlxCamera;
var poop:FlxText;
var subtitlemark:FlxSprite;

var data = [];
function create() {
	lyricalCam = new FlxCamera();
	lyricalCam.bgColor = 0;
	FlxG.cameras.add(lyricalCam, false);
	data = json.stuff;

	for (j in data) j.triggered = false;

	subtitlemark = new FlxSprite().makeGraphic(1, 1, FlxColor.BLACK);
	subtitlemark.visible = false;
	subtitlemark.alpha = 0.5;
	subtitlemark.camera = lyricalCam;
	add(subtitlemark);

	poop = new FlxText();
	poop.setFormat(Paths.font('Pixim.otf'), 32, FlxColor.WHITE, FlxTextAlign.CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
	poop.borderSize = 2.5;
	poop.text = "";
	poop.screenCenter(FlxAxes.X);
	poop.y = FlxG.height * 0.9 + (Options.downScroll ? 65 : -65);
	poop.antialiasing = Options.antialiasing;
	poop.camera = lyricalCam;
	add(poop);

	switch(songName.toLowerCase()) {
		case 'try harder':
			poop.font = Paths.font('Sonic Advanced 2.ttf');
			poop.size += 10;

		case 'execution':
			poop.font = Paths.font('nintendo-nes-font.ttf');
			poop.size -= 7;
			poop.antialiasing = false;

		case 'accelerant':
			poop.font = Paths.font('impact.ttf');
			poop.size += 10;
	}
}

function update(elapsed) {
	var stepFloat = Conductor.songPosition / Conductor.stepCrochet;

	for (j in data) {
		if (!j.triggered && curStep >= j.timestamp) {
			j.triggered = true;
			showLyric(j);
		}
	}

}

function showLyric(j) {
	poop.text = StringTools.replace(j.lyric, "'", "");
	poop.color = FlxColor.fromString(j.color);
	poop.antialiasing = Options.antialiasing;
	poop.screenCenter(FlxAxes.X);

	subtitlemark.scale.set(poop.width + 20, poop.size + 8);
	subtitlemark.updateHitbox();
	subtitlemark.x = (FlxG.width / 2) - subtitlemark.width / 2;
	subtitlemark.y = poop.y + 2;
	subtitlemark.visible = poop.text != "";

	if (songName.toLowerCase() == "execution") {
		subtitlemark.y -= 6;
	}

}
