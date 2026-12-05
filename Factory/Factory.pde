//Object Oriented Game Assignment
//Due December 9th 2026

//(!) How to play (!)
//Move your mouse to the left/middle/right of the screen selects filters
//(don't go too far to the sides!)
//If the filter matches with the falling factory products, you earn score
//If you use the wrong filter, you get fired!
//Wage is $3/hour

movingFilter yes = new movingFilter();
ArrayList<Thing>things;
float objectPosY;

//timer
int randomTimerGoal = 60;
int timer;

int thingCount = 0;
int selectedFilter;

//highscore and score mechanic
int score;
int highScore;

//if true, game is over
boolean gameOver = false;

//PImages for pixel art
PImage bolt;
PImage nut;
PImage junk1;
PImage junk2;
PImage filter;
PImage backgroundElement;
PImage restart;

void setup(){
  size(400,400);
  things = new ArrayList<Thing>();
  
  //PImages for pixel art
  bolt = loadImage("bolt.png"); 
  nut = loadImage("nut.png");
  junk1 = loadImage("junk1.png");
  junk2 = loadImage("junk2.png");
  filter = loadImage("filter.png");
  backgroundElement = loadImage("factoryBackgroundElement.png");
  restart = loadImage("mouseIcon.png");
}

void draw(){
  background(0);
  noSmooth();
  image(backgroundElement,0,272,400,48);
  timer++;
  for(int i=0;i<things.size();i++){
    Thing test  = things.get(i);
    test.display();
  }
  
  //highscore
  //if your points exceed the high score points then it records it 
  //(as long as you don't close the program)
  if (score > highScore){
    highScore = score;
  }

  //highscore text display
  fill(255);
  text("SCORE: " + score, 330,50);
  text("BEST: " + highScore, 330,70);
  
  //randomized timer
  //spawns a new falling thing every 1-4 seconds
  if(timer >=randomTimerGoal&&gameOver==false){
    things.add(new Thing());
    randomTimerGoal=round(random(1,4)*60);
    timer =0;
    bugfix=false;
  }
  //displays game over screen
  yes.move();
  if(gameOver==true){
    image(restart,178,40,44,120);
  }
}
//if you click anywhere on the screen after you get a game over
//it will restart the game.
void mousePressed(){
  if(gameOver==true){
    gameOver=false;
    score=0;
    
  }
}
