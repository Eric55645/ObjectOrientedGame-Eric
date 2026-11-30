//class for the filter movement and hit registration etc

class movingFilter{
float posX1;
//selectedFilter variable
// 0 = no filter (edges)
// 1 = leftmost (x 44-148)
// 2 = middle (x 148-252)
// 3 = rightmost (x 252-356)
int selectedFilter;
  

void move(){
  rectMode(CORNERS);
  rect(44+mouseX-200,262, 356+mouseX-200,330);
  //checks which filter the objects are going to fall into
  if ((mouseX>0)&&(mouseX<44)||(mouseX>356)&&(mouseX<400)){
    selectedFilter=0;
  }
  if ((mouseX>44)&&(mouseX<148)){
    selectedFilter=1;
  }
  if ((mouseX>148)&&(mouseX<252)){
    selectedFilter=2;
  }
  if((mouseX>252)&&(mouseX<356)){
    selectedFilter=3;
  }
  println(selectedFilter);
}
}
