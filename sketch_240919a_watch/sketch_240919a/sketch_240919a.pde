size (500, 500);

int largeRadius = 150 , smallRadius = 20;

int xCenter = width/2 , yCenter = height/2;

ellipse ( xCenter, yCenter, largeRadius*2, largeRadius*2);

for ( int i = 0; i < 12; i++){
  float angle = radians( i * 30 - 90);
  
  float smallCircleX = xCenter + cos(angle) * largeRadius;
  float smallCircley = yCenter + sin(angle) * largeRadius;
ellipse ( smallCircleX, smallCircley, smallRadius*2, smallRadius*2);


}
