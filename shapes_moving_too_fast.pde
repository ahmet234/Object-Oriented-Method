abstract class Shape{
  float x, y;
  Shape(){
    x = random(width);
    y = random(height);
    //println("This is shape");
  }
  void jiggle(){
    float speed = 3;
    x+= speed * random(-1, 1);
    y+= speed * random(-1, 1);
  }
  abstract void display();
}
class Circle extends Shape{
  float d = 30;
  Circle(float ld){
    d = ld;
    //println("This is Cricle");
  }
   Circle (float ld, int grayScale){
    fill(grayScale);
    
  }
  Circle ( float ld, int r, int g, int b){
    fill(r, g, b);
    
  }
    
  
 void display(){
    ellipse(x, y, d, d );
 }


}
Circle a;
Circle b;
Circle c;

void setup(){
  
  size(800, 600);

}
void draw(){
  
  background(192);
  a = new Circle(30);
  b = new Circle (40, 70);
  c = new Circle(30, 255, 128, 128);
  a.display();
  b.display();
    
}
  
