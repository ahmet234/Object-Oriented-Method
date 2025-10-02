class Ball{
private float r; 
float x , x2;
float y, y2;
float vx, vx2;
float vy , vy2;
float gravity = 0.2;
double d ;
boolean rs = false;
  Ball(){

    r = 15;
    vx = 2;
    vx2=2;
    vy =-3;
    vy2=-3;
    x = 15;
    y= 15;
    x2= 700;
    y2=10;
  }
  void update(){
   d=Math.sqrt((x - x2) * (x - x2)  + (y - y2) * (y - y2));
   vy +=gravity;
   x +=vx;
   y +=vy;

   if ( y > height -r ){
     y = height-r;
     vy *=-0.9;
   }
   if (x > width -r){
     x = width -r;
     vx=-2;
   }if(x < r ){
   vx=2;
   }
   vy2+=gravity;
   x2 +=vx2;
   y2 +=vy2;
   if (y2 > height -r) {
     y2 = height-r;
     vy2*= -0.9;}
   if (x2 > width -r){
     x2 = width -r;
     vx2=-2; }
   if(x2 < r ){
   vx2=2;
   }
   //println(x , "///" , x2);
    
    if (d <= 2 * r && !rs) {
     println("cond" + x +"/////" + x2);
      vx *= -1;
      vx2*= -1;
      rs = true;
   }
    if (d > 2 * r){
     rs = false;
    }
  }
  void show(){
    fill(150);
    ellipse (x, y, r*2, r*2);
    fill(300);
    ellipse (x2, y2, r*2, r*2);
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
