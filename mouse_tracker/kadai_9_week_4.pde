int[] array_x = new int[10];
int[] array_y = new int[10];

void setup() {
  size(500, 500);
  background(240);
}

void draw() {
  background(240); 
  
  fill(100, 200, 250); 
  ellipse(mouseX, mouseY, 50, 50); 
  
  fill(0); 
  text("Mouse X: " + mouseX + "  Mouse Y: " + mouseY, 20, 20);

  addPosition(mouseX, mouseY);
  
  // Display the stored positions in the sketch
  for (int i = 0; i < array_x.length; i++) {
    text("X: " + array_x[i] + " Y: " + array_y[i], 20, 50 + i * 20);
  }
  
  printPositions();
}

void addPosition(int x, int y) {

  for (int i = 0; i < array_x.length - 1; i++) {
    array_x[i] = array_x[i + 1];
    array_y[i] = array_y[i + 1];
  }
  
 
  array_x[array_x.length - 1] = x;
  array_y[array_y.length - 1] = y;
}

void printPositions() {
  
  print("X positions: ");
  for (int i = 0; i < array_x.length; i++) {
    print(array_x[i] + " ");
  }
  println(); 
  
  print("Y positions: ");
  for (int i = 0; i < array_y.length; i++) {
    print(array_y[i] + " ");
  }
  println(); 
  println("---------------------");
}
