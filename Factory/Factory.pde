//Object Oriented Game Assignment
//Due December 9th 2026
movingFilter yes = new movingFilter();
float objectPosY;
//selectedFilter variable
// 0 = no filter (edges)
// 1 = leftmost (x 44-148)
// 2 = middle (x 148-252)
// 3 = rightmost (x 252-356)
int selectedFilter;

void setup(){
  size(400,400);
  
}

void draw(){
  background(0);
  yes.move();

}
