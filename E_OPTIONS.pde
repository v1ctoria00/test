void options() {
  background(OTHERbackground);
  strokeWeight(0);
  fill(SoftCoralPink);
  
  ClickerSelector();
  done(620, 670);
  
  selectButtons();
  //circle(150, 130, 150);
  image(SADKITTY, 46, 30, 205, 205);
  //circle(150, 370, 150);
  image(HUNGRYKITTY, 58, 285, 180, 180);
  //circle(150, 630, 150);
  image(ANGRYKITTY, 46, 514, 205, 205);
  
  slider();
}

//
void ClickerSelector() {
  //image(SelectedClicker);
  fill(SoftCoralPink);
  circle(525, 280, 400);
}

//
void optionsClicks() {
  if(mouseX > 620 && mouseX < 740 && mouseY > 670 && mouseY < 730);
  mode = INTRO;
}

void mouseDragged() {
  controlSlider();
}

void slider() {
  strokeWeight(7);
  stroke(SLIDEPINK);
  fill(SLIDEPINK);
  line(350, 550, 690, 550);
  circle(sliderX, 550, 20);
  strokeWeight(5);
}

void controlSlider() {
  if (mouseX > 350 && mouseX < 690 && mouseY > 530 && mouseY < 570) {
    sliderX = mouseX;
  }
  r = map(sliderX, 250, 690, 100, 200);
}

void selectButtons() {
  //
  if (dist(150, 130, mouseX, mouseY) < 75) {
   strokeWeight(2);
   stroke(White);
  } else { 
    strokeWeight(2);
    stroke(LightRose);
  } 
  fill(PaleBlush);
  circle(150, 130, 150);
  
  //
  if (dist(150, 370, mouseX, mouseY) < 75) {
   strokeWeight(2);
   stroke(White);
  } else { 
    strokeWeight(2);
    stroke(LightRose);
  } 
  fill(PaleBlush);
  circle(150, 370, 150);
  
  //
  if (dist(150, 630, mouseX, mouseY) < 75) {
   strokeWeight(2);
   stroke(White);
  } else { 
   strokeWeight(2);
   stroke(LightRose);
  } 
  fill(PaleBlush);
  circle(150, 630, 150);
}



void done(int x, int y) {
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
  text("DONE", x + 60, y + 30);
}
