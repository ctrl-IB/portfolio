class Point { //template
 float x; //declaring variables
 float y;
 float z;
 float s;

  Point(float sx, float sy, float sz, float ss) { //i'm going to call this method
    x = sx; //initialising variables
    y = sy;
    z = sz;
    s = ss;
  }
  
  void displayIntro(){
   fill(255, 0, 0);
   circle(x, y, z);
    
  }
  
  void big() {
   z = z+0.5; 
  }
  
  void small() {
    s = s-0.5;
  }
}
