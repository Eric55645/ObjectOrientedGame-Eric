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
//thing counter for end screen results (?)
int thingCount = 0;

//selectedFilter variable
// 0 = no filter (edges)
// 1 = leftmost (x 44-148)
// 2 = middle (x 148-252)
// 3 = rightmost (x 252-356)
int selectedFilter;

//highscore and score mechanic
int score;
int highScore;

//if true, game is over
boolean gameOver = false;

void setup(){
  size(400,400);
  things = new ArrayList<Thing>();
}

void draw(){
  background(0);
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
  yes.move();
}
//if you click anywhere on the screen after you get a game over
//it will restart the game.
void mousePressed(){
  if(gameOver==true){
    gameOver=false;
    score=0;
    
  }
}
