class KeyHandler{
  int[] KEYS = {65,87,68,83,32,16,10,67,89,84,85};
  int LEN = KEYS.length;
  boolean[] keysDown = new boolean[LEN];
  public KeyHandler(){
    for(int i = 0; i < LEN; i++){
      keysDown[i] = false;
    }
  }
  void handle(int k, boolean state){
    for(int i = 0; i < LEN; i++){
      if(KEYS[i] == k){
        keysDown[i] = state;
      }
      if(i == 6 && KEYS[i] == k && state){ // ENTER to toggle mouse lock
        TRAP_MOUSE = !TRAP_MOUSE;
        r.confinePointer(TRAP_MOUSE);
        r.setPointerVisible(!TRAP_MOUSE);
      }
      if(i == 7 && KEYS[i] == k && state){
        // 'C' toggles following/possessing a specimen.
        followSpecimen = !followSpecimen;
        if(followSpecimen){
          // Entering follow mode: make sure we have a specimen,
          // and hand player control to it.
          if(closest_AI == null){
            getClosestAI();
          }
          if(closest_AI != null){
            controlledAgent = closest_AI;
          }
        }else{
          // Leaving follow mode: give control back to the main player.
          if(players.size() > 0){
            controlledAgent = players.get(0);
          }else{
            controlledAgent = null;
          }
        }
      }
      if(i == 9 && KEYS[i] == k && state && followSpecimen){
        // 'T' cycles along the current specimen's target chain.
        if(closest_AI != null && closest_AI.target != null &&
           getSpeciesType(closest_AI.target.species) >= 1){
          closest_AI = closest_AI.target;
          // Also move player control to the new specimen.
          controlledAgent = closest_AI;
        }
      }
    }
  }
  boolean keysToAction(int n){
    if(n <= 4){ // WASD and space
      return keysDown[n];
    }else if(n == 7){ // wandering
      return keysDown[8];
    }
    return false;
  }
}
