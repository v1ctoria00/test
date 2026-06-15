void pause() {
  fill(OTHERbackground); 
  stroke(OTHERbackground);
  rect(0, 0, 800, 800);
  image(DIZZYKITTY, 200, 100, 400, 400);
  fill(Texttext); 
  textFont(cute_notes);
  text("GAME PAUSED", 400, 480);
  
  textSize(50);
  fill(White);
  circle(100, 100, 80);
  fill(Texttext);
  textFont(chunky_playful);
  text("<", 100, 95, 100);
}

void pauseClicks() {
  if (dist(mouseX, mouseY, 100, 100) < 35) {
    mode = GAME;
  }
}
