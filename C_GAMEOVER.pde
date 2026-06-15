void gameover() {
  background(OTHERbackground);
  image(YOULOSEKITTY, 200, 100, 400, 400);
  fill(Texttext); 
  textFont(cute_notes);
  text("YOU LOSE!", 400, 460);
  exit(620, 670);
}

void gameoverClicks() {
  if(mouseX > 620 && mouseX < 740 && mouseY > 670 && mouseY < 730);
  mode = INTRO;
}

void exit(int x, int y) {
  if(mouseX > x && mouseX < x + 100 && mouseY > y && mouseY < y + 70) {
    stroke(White);
  } else { 
    stroke(LightRose);
  } 
  fill(PaleBlush);
  rect(x, y, 120, 60);
  textFont(chunky_playful);
  fill(Texttext);
  textSize(50);
  text("EXIT", x + 60, y + 30);
}
