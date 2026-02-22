public var dadCam:Array<Float> = [0, 0];
public var bfCam:Array<Float> = [0, 0];
public var gfCam:Array<Float> = [0, 0];
public var zoomingShit:Array<Float> = [0, 0, 0]; // 0=BF, 1=DAD, 2=GF

function onEvent(_) {
    if (_.event.name == "Camera Movement" || _.event.name == "Camera Position")
        _.cancelled = true;

    switch (_.event.name) {
        case "Camera Position":
            var useMiddle:Bool = (_.event.params[0] == "middle" || _.event.params[1] == "middle");
            var camTargetX:Float;
            var camTargetY:Float;

            if (useMiddle) {
                var dadX = (dadCam[0] == 0) ? dad.getCameraPosition().x : dadCam[0];
                var bfX = (bfCam[0] == 0) ? boyfriend.getCameraPosition().x : bfCam[0];
                camTargetX = (dadX + bfX) / 2;

                var dadY = (dadCam[1] == 0) ? dad.getCameraPosition().y : dadCam[1];
                var bfY = (bfCam[1] == 0) ? boyfriend.getCameraPosition().y : bfCam[1];
                camTargetY = (dadY + bfY) / 2;
            } else {
                camTargetX = Std.parseFloat(_.event.params[0]);
                camTargetY = Std.parseFloat(_.event.params[1]);
            }

            var targetName:String = _.event.params[6];
            var zoomIndex = (targetName == "GF") ? 2 : (targetName == "Dad") ? 1 : 0;

            if (zoomingShit[zoomIndex] != null && zoomingShit[zoomIndex] != 0)
                defaultCamZoom = zoomingShit[zoomIndex];

            trace('$camTargetX, $camTargetY zoom: ${zoomingShit[zoomIndex]}');

            switch (targetName) {
                case "Dad": curCameraTarget = 0;
                case "BF": curCameraTarget = 1;
                case "GF": curCameraTarget = 2;
                default: curCameraTarget = 2;
            }

            cancelTween("cameraMovement");
            camFollow.setPosition(camTargetX, camTargetY);

            applyCameraTween(_.event.params[4], _.event.params[3], _.event.params[2], _.event.params[5]);

        case "Camera Movement":
            curCameraTarget = Std.int(_.event.params[0]);

            var baseCam:Array<Float>;
            switch (curCameraTarget) {
                case 0: baseCam = dadCam;
                case 1: baseCam = bfCam;
                case 2: baseCam = gfCam;
                default: baseCam = gfCam;
            }
            if(curCameraTarget == null) curCameraTarget = 1;
            var defaultChar = PlayState.instance.strumLines.members[curCameraTarget].characters[0];
            var camTargetX = ((baseCam[0] == 0) ? defaultChar.getCameraPosition().x : baseCam[0]) + (_.event.params[1] ?? 0);
            var camTargetY = ((baseCam[1] == 0) ? defaultChar.getCameraPosition().y : baseCam[1]) + (_.event.params[2] ?? 0);

            cancelTween("cameraMovement");
            camFollow.setPosition(camTargetX, camTargetY);

            applyCameraTween(_.event.params[5], _.event.params[4], _.event.params[3], _.event.params[6]);
    }
}

function onCameraMove(event) {
    if (zoomingShit[curCameraTarget] != 0)
        defaultCamZoom = zoomingShit[curCameraTarget];
    event.cancelled = true;
}

function cancelTween(key:String) {
    var tween = eventsTween.get(key);
    if (tween != null) {
        if (tween.onComplete != null)
            tween.onComplete(tween);
        tween.cancel();
    }
}

function applyCameraTween(mode:String, beatSync:Bool, duration:Float, ease:String) {
    switch (mode) {
        case "CLASSIC":
            return;
        case "INSTANT":
            FlxG.camera.focusOn(camFollow.getPosition());
        default:
            var time = beatSync ? ((60 / Conductor.bpm) * 16) * duration : (Conductor.stepCrochet / 1000) * duration;
            eventsTween.set("cameraMovement", FlxTween.tween(
                FlxG.camera.scroll,
                { x: camFollow.x - FlxG.camera.width * 0.5, y: camFollow.y - FlxG.camera.height * 0.5 },
                time,
                { ease: CoolUtil.flxeaseFromString(mode, ease) }
            ));
    }
}
