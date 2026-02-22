function onNoteHit(event){
    if (event.noteType == "hey!"){
        event.cancelAnim();
		event.characters.playAnim('hey', true, 'SING', false, 0);
    }
}