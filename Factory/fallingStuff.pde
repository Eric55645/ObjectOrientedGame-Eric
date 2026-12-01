//objects that fall, required to be sorted or you lose

//different types of things that fall
//1 is sorted into the left (bolt)
//2 is sorted into middle (the shredder)
//3 is sorted into the right (nut)

int thingType;


//john carpenter
class thing{
  //assignment requirement
  //position, velocity, acceleration PVectors
  PVector pos,vel,acc;
  
 void fall(){
  pos = new PVector(200,0);
  vel = new PVector(0,0);
  acc = new PVector(0,1);
  vel.y=vel.y+acc.y;
  pos.y=pos.y+vel.y;
  fill(255);
  ellipse(pos.x,pos.y,50,50);
  
 }
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
}
