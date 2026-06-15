void game() {
  background(background);
  
  fill(LightRose);
  stroke(White);
  strokeWeight(5);
  circle(x, y, d);
  
  fill(White);
  textFont(cute_notes);
  text("Score: " + score, width/2, 50);
  text("Lives: " + lives, width/2, 100);
  
  x = x + vx;
  y = y + vy;
  
  if(x < 0 || x > width) {
    vx = vx * -1;
  }
  if(y < 0 || y > height) {
     vy = vy * -1;
  }
  
  //pause 
  fill(White);
  circle(100, 100, 70);
  fill(Texttext);
  textFont(chunky_playful);
  text("||", 100, 100, 10);
  
}


void gameClicks() {
  if (dist (mouseX, mouseY, x, y) < 100) {
    score = score + 1;
    //sound
    //sound
  } else if (dist(mouseX, mouseY, 100, 100) < 35) {
    mode = PAUSE;
  } else { 
    lives = lives - 1;
    //sound
    //sound
    if(lives == 0)  {
    mode = GAMEOVER;
    //sound 
    //sound
    }
  }
}
