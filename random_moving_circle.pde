int x; 
int y;
int vx;
int vy;
int r;
int [] x_array = new int [10];
int [] y_array = new int [10];
void setup(){
  size (800, 600);
  x = 50;
  y = 50;
  vy = 5;
  vx = 5;
  r = 50;
    for (int i = 0; i < x_array.length; i++){
    x_array[i]= (int)random(width-50);
    y_array[i]= (int)random(height-50);
    println( " x " +x_array[i]);
    println( " y " +y_array[i]);
    }
}

void draw() {

  
   background(192);
   for (int j = 0; j < x_array.length; j++){
   ellipse (x_array[j] ,y_array[j] , r*2, r*2);
   x_array[j]+=vx;
   if ( y_array[j]- r <= 0){
     vx=5;
     vy=0;
     x_array[j]+=vx;
   }
 
   if (x_array[j] + r >= width ){
      vy=5;
      y_array[j]+=vy;
      vx = 0;   
   } 
 
   if( y_array[j] + r >= height ){
     vx=-5;
     x_array[j]+=vx;
     vy=0;   
   }
 
     if(x_array[j] - r <= 0){
     vx=0;
     vy=5;
     y_array[j]-=vy; 
   }
 
   }
  }   
  



  
