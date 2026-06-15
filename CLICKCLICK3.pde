//colour set up
color background = #facdd8;
color OTHERbackground = #fce6f0;
color Texttext = #f5a4ca;
color PaleBlush = #FADAD9;
color LightRose = #F3C3C5;
color SoftCoralPink = #E9ABAE;
color WarmPink = #E0959C;
color MutedRaspberry = #D78289;
color AntiqueRose = #CE6F79;
color VintagePink = #C65C69;
color White = #FFFFFF;
color SLIDEPINK = #f2b3c6;
color OUTLINE = #f7cdd4;
color SELECTOUTLINE = #fae3ed;
color eyes = #5c3927;

//Modes
int mode; 
final int INTRO = 0;
final int GAME = 1;
final int PAUSE = 2;
final int GAMEOVER = 3;
final int LEVELS = 4;
final int WIN = 5;
final int OPTIONS = 6; 

float x, y, d = 100;
float vx, vy;

float r;
float sliderX;

int score, lives, highScore;

PFont chunky_playful;
PFont cute_notes;

//
PImage YOULOSEKITTY;
PImage DIZZYKITTY;
PImage ANGRYKITTY;
PImage HAPPYKITTY;
PImage SADKITTY;
PImage HUNGRYKITTY;

boolean YOULOSEKITTYOn;
boolean DIZZYKITTYOn;
boolean ANGRYKITTYOn;
boolean HAPPYKITTYOn;
boolean SADKITTYOn;
boolean HUNGRYKITTYOn;

//setup
void setup() {
  size(800, 800);
  mode = INTRO;
  
  chunky_playful = createFont("Chunky Playful.otf", 72);
  cute_notes = createFont("Cute Notes copy.ttf", 50);

  x = 500;
  y = 500;
  d = 100;
  vx = random(-5, 5);
  vy = random(-5, 5);

  score = 0;
  lives = 5;
  highScore = 0;
  
  sliderX = 525;
  
  YOULOSEKITTY = loadImage("YOU LOSE.png");
  DIZZYKITTY = loadImage("DIZZY KITTY.png");
  ANGRYKITTY = loadImage("ANGRY KITTY.png");
  HAPPYKITTY = loadImage("HAPPY KITTY.png");
  SADKITTY = loadImage("SAD KITTY.png");
  HUNGRYKITTY = loadImage("HUNGRY KITTY.png");
  
  boolean YOULOSEKITTYOn = false;
  boolean DIZZYKITTYOn = false;
  boolean ANGRYKITTYOn = false;
  boolean HAPPYKITTYOn = false;
  boolean SADKITTYOn = false;
  boolean HUNGRYKITTYOn = false;
}

//draw
void draw() {
  if (mode == INTRO) {
    intro();
  } else if (mode == GAME) {
    game(); 
  } else if (mode == PAUSE) {
    pause();
  } else if (mode == GAMEOVER) {
    gameover();
  } else if (mode == LEVELS) {
    levels();
  } else if (mode == WIN) {
    win();
  } else if (mode == OPTIONS) {
    options();
  } else { 
    println("Error: Mode = " + mode);
  }
  
}

void mouseReleased() {
  if (mode == INTRO) {
    introClicks();
  } else if (mode == GAME) {
    gameClicks(); 
  } else if (mode == PAUSE) {
    pauseClicks();
  } else if (mode == GAMEOVER) {
    gameoverClicks();
  } else if (mode == OPTIONS) {
    optionsClicks();
  } else { 
    println("Error: Mode = " + mode);
  }
}
