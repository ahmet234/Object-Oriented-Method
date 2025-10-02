class Shape {
   float x, y;
   Shape(){
     x = random(width);
     y = random(height);
   }
   void jiggle(){
     float speed = 3;
     x+=speed*random(-1,1);
     y+=speed*random(-1,1);
   }
   void display(){
     stroke (255, 0, 0);
     strokeWeight(8);
     point(x, y);
   
   }
}
class Circle extends Shape{
  
  public float d;
  Circle(float x){
    d = x;
  }
  void display(){
    //super.display();
    ellipse(x, y, d, d);
    super.display();
  }
}
class Square extends Shape{
  void display(){
    rect(x, y, 40, 40);
  
}
}
Circle s;
Square q;

void setup(){
  size (800, 600);
  s = new Circle(50.0);
  q = new Square();
}

void  draw(){
  background(192);
  s.jiggle();
  s.display();
  q.jiggle();
  q.display();
}
