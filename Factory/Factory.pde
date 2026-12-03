//Object Oriented Game Assignment
//Due December 9th 2026
movingFilter yes = new movingFilter();
ArrayList<Thing>things;
float objectPosY;
int randomTimerGoal = 60;
int timer;
int thingCount = 0;
//selectedFilter variable
// 0 = no filter (edges)
// 1 = leftmost (x 44-148)
// 2 = middle (x 148-252)
// 3 = rightmost (x 252-356)
int selectedFilter;

//highscore and score mechanic
int score;
int bestScore;

void setup(){
  size(400,400);
  things = new ArrayList<Thing>();
}

void draw(){
  background(0);
  timer++;
  //highscore
  //if your points exceed the high score points then it records it 
  //(as long as you don't close the program)
  if (score > bestScore){
    bestScore = score;
  }
  for(int i=0;i<things.size();i++){
    Thing test  = things.get(i);
    test.display();
  }
  //randomized timer
  //spawns a new falling thing every 10-15 seconds
  if(timer >=randomTimerGoal){
    things.add(new Thing());
    randomTimerGoal=round(random(2,7)*60);
    timer =0;
  }
  yes.move();
}
