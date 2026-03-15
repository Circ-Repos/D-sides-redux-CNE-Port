// // camera displacement
// public var camDisplaceX:Float = 0;
// public var camDisplaceY:Float = 0;
// public var camDisplaceXTarget:Float = 0;
// public var camDisplaceYTarget:Float = 0;
// public var camStrength:Float = 1;

// // simple offsets
// public var playCamOffset = [
//     [-30,0],
//     [0,25],
//     [0,-40],
//     [30,0]   
// ];

// public var gfCamOffset = [
//     [-20,0],
//     [0,20],
//     [0,-20],
//     [20,0]
// ];

// public var opponentCamOffset = [
//     [-80,0],
//     [0,15],
//     [0,-50],
//     [80,0]
// ];

// function onNoteHit(event)
// {
//     var char = event.characters[0];

//     var anim = event.direction;
//     var offsets;

//     // choose which offset table to use
//     if(event.characters.isPlayer == true)
//         offsets = playCamOffset;
//     else if(char.curCharacter == "gf") //how do i even tell if yo ass gf?
//         offsets = gfCamOffset;
//     else
//         offsets = opponentCamOffset;

//     var offset = offsets[anim];
//     trace(offset);

//     if(offset == null) return;
//     camDisplaceXTarget = offsets[anim][0];
//     camDisplaceYTarget = offsets[anim][1];

//     camStrength = 1;
// }

// function postUpdate(elapsed:Float)
// {
//     camDisplaceX = lerp(camDisplaceX, camDisplaceXTarget, elapsed * 8);
//     camDisplaceY = lerp(camDisplaceY, camDisplaceYTarget, elapsed * 8);

//     // decay back to zero
//     camDisplaceXTarget = lerp(camDisplaceXTarget, 0, elapsed * 4);
//     camDisplaceYTarget = lerp(camDisplaceYTarget, 0, elapsed * 4);
// }

// //------------------------------------------------------------------
// // HELPER LERP
// //------------------------------------------------------------------
// function lerp(a:Float, b:Float, t:Float)
// {
//     return a + (b - a) * t;
// }