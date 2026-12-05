//objects that fall, required to be sorted or you lose

//different types of things that fall
//1 is sorted into the left (bolt)
//2 is sorted into middle (the shredder)
//3 is sorted into the right (nut)

int thingType;
int junkType;

//prevents the score from going up every frame
boolean bugfix=false;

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
  junkType=round(random(1,2));
  }
  
 void display(){
   //gravity (acceleration) calculations
  vel.y=vel.y+acc.y;
  pos.y=pos.y+vel.y;
  
 //image displays of falling things
  if(thingType==1){
  image(nut,pos.x-7,pos.y-8,15,15);
  }
  if(thingType==2){
   if(junkType==1){
     image(junk1,pos.x-14,pos.y-24,28,48);
   }
   if(junkType==2){
     image(junk2,pos.x-20,pos.y-20,40,40);
   }
  }
  if(thingType==3){
  image(bolt,pos.x-18,pos.y-18,36,36);
  }
  
 //filtering
 //had to add "bugfix" variable since it spammed points when you got one in lol
 if(pos.y>=262&&pos.y<=280){
   if(thingType==selectedFilter){
     if(bugfix==false){
     bugfix=true;
     score++;
     things.remove(things.size()-1);
     }
     else{
     }
   }
   else{
     gameOver=true;
     things.remove(things.size()-1);
     println("Game over!");
     println("Press anywhere to restart!");
   }
 }
 }

  

  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
}
