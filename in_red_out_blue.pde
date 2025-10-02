int in = 0; 
int out = 0; 

void setup() {
  size(480, 480);
  background(192);
  ellipse(240, 240, 480, 480);
}

void draw() {
  int x = (int) random(width);
  int y = (int) random(height);
  
  if (isInside(x, y)) {
    fill(255, 0, 0);
    in++; 
  } else {
    fill(0, 0, 255); 
    out++; 
  }
  
  rect(x, y, 5, 5);
  
  println((double) 4 * in / (in + out));
}

boolean isInside(int a, int b) {
  float centerX = 240;  
  float centerY = 240;
  float radius = 240; 
  

  float distance = dist(a, b, centerX, centerY);
  
  return distance <= radius; 
}
