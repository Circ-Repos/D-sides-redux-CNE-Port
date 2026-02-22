function postCreate(){
    healthBarBG.loadGraphic(Paths.image('game/healthBarOverlay'));
    healthBarBG.offset.x = 5;
    healthBarBG.offset.y = 10;
    remove(healthBarBG, true);
    insert(members.indexOf(healthBar) + 1, healthBarBG);
}