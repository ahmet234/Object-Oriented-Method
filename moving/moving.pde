float r = 40 , y = 100 , x = 0 , mstart = 0.52 , mend = 5.76, speed = 5 , x_qu= 400,
x_sq2 = 600; 
void setup (){
  size(800,200);
}

void draw(){
  background(0);
  
  fill(255*(x/width), 0, 0);
  arc (x, y, r, r, mstart, mend);
  x = x + speed;
  
  if (x < x_qu){
    fill(255,0,0);
    square(x_qu, y , 25);
  }
  else {fill(0,0,0);
    square(x_qu, y , 0);}
    

}
 
