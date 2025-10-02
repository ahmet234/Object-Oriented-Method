
class Ball{
private float r; 
float x;
float y;
float vx;
float vy;
  
  Ball(){

    r = 50;
    x = 50;
    y = 50;
    vx = 5;
    vy = 5;
  }
  void update(){
    if ( y- r <= 0){
     vx=20;
     vy=0;
     x+=vx;
   }
 
   if (x + r >= width ){
      vy=25;
      y+=vy;
      vx = 0;   
   } 
 
   if( y + r >= height ){
     vx=-15;
     x+=vx;
     vy=0;   
   }
 
     if(x - r <= 0){
     vx=0;
     vy=10;
     y-=vy; 
   }
      
  }
  void show(){
    fill(vx+vy*10, x , y);
    ellipse (x, y, r*2, r*2);
  }
}



Ball a;

void setup(){
  size (800, 600);
   a = new Ball();
}
void draw(){
  background(192);
  a.update();
  a.show();
}
