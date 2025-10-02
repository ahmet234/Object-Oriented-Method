int[] data = {132, 250, 92, 40}; // Sample data for the bar graph
int x = 100;
void setup() {
  size(700, 300);
  background(240); 
  int color_chnage = 0;
for (int i = 0; i < data.length; i++){
    rect(x,50,data[i],30);
    fill(color_chnage);
    textSize(15);
    text(data[i], x,100);
    x = x+data[i];
    println(color_chnage);
    color_chnage+=50;
    
    }}
