//objects that fall, required to be sorted or you lose

//different types of things that fall
//1 is sorted into the left (bolt)
//2 is sorted into middle (the shredder)
//3 is sorted into the right (nut)

int thingType;


//john carpenter
class Thing{
  //assignment requirement
  //position, velocity, acceleration PVectors
  PVector pos,vel,acc;
  
  Thing(){
  pos = new PVector(200,0);
  vel = new PVector(0,0);
  acc = new PVector(0,0.1);
  //randomizes the type of thing that can spawn
  //will also visually change it
  thingType=round(random(1,3));
    
  }
  
 void display(){
   //gravity (acceleration) calculations and the object itself
  vel.y=vel.y+acc.y;
  pos.y=pos.y+vel.y;
  
  //visual changes
  //currently placeholders until pixel art is added, so it can be tested
  if(thingType==1){
  fill(0,255,0);
  rect(pos.x-12.5,pos.y-25,pos.x+12.5,pos.y+25);
  }
  
  if(thingType==2){
   fill(255,0,0);
   rect(pos.x-25,pos.y-25,pos.x+25,pos.y+25);
    
  }
  if(thingType==3){
  fill(0,0,255);
  ellipse(pos.x,pos.y,50,50);
  }
  



 }

void reachFilter(){
  //filter y: 262
  
}
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
}
