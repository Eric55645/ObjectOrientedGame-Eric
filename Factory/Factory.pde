//Object Oriented Game Assignment
//Due December 9th 2026
movingFilter yes = new movingFilter();
ArrayList<thing>things;
float objectPosY;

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
  things = new ArrayList<thing>();
}

void draw(){
  background(0);
  yes.move();
  //highscore
  //if your points exceed the high score points then it records it 
  //(as long as you don't close the program)
  if (score > bestScore){
    bestScore = score;
  }
  for(int i=0;i<things.size;i++){
    
  }
  println(millis());
}
