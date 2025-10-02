abstract class Shape{
  float x, y;
  Shape(){
    x = random(width);
    y = random(height);
    println("This is shape");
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
    println("This is Cricle");
  }
 void display(){
    ellipse(x, y, d, d );
 }

}
class Square extends Shape{
  float d = 30;
  Square (float ld){
    d = ld;
  }
  void display(){
      square(x, y, d);
  }
}

Shape [] arr;
void setup(){
  
  size(800, 600);
    arr = new Shape [10];
  for (int i =0; i < arr.length; i++){
    if (random(1)< 0.5){
      arr[i] = new Circle(random(10) + 10);

  }else { arr[i] = new Square( random(10)+10);
  }
  println(arr[i].getClass());
  }
}
void draw(){
  
  background(192);
  for (int i = 0; i < arr.length; i++){
    arr[i].jiggle();
    arr[i].display();
    
}}
  
