public class Shape {
  //  VARIABLES
  
  // dimensions
  int x1;
  int y1;
  int x2;
  int y2;
  int x3;
  int y3;
  int x4;
  int y4;
  int w; //width
  int h; //height
  
  // fill colors
  int opacity = 255;
  color ogClr; //original color upon initialization
  color clr; //fill color
  
  // stroke colors
  color ogStrk; //original stroke color upon initialization
  color strk; //stroke color
  int strkOp = 255; //stroke opacity
  float strkW; //stroke weight
  
  // checks what kind of shape was initialized
  String shapeType;
  
  
  //-----------------------------------------------------------------------------
  
  //  CONSTRUCTORS!!!!!!!!
  // diff params = diff shape type
  
  // rect
  public Shape(int x, int y, int w, int h, color fill) {
    x1 = x;
    y1 = y;
    this.w = w;
    this.h = h;
    clr = fill;
    ogClr = fill;
    shapeType = "rectangle";
  }
  
  // circle
  // (technically an ellipse but will only be used to make circles in this program)
  // d = diameter ; width and height are both treated as diameter bc assumes it is a circle
  public Shape(int x, int y, int d, color fill) {
    x1 = x;
    y1 = y;
    w = d;
    h = d;
    clr = fill;
    ogClr = fill;
    shapeType = "circle"; 
  }
  
  // quad
  public Shape(int x1, int y1, int x2, int y2, int x3, int y3, int x4, int y4, color fill) {
    this.x1 = x1;
    this.y1 = y1;
    this.x2 = x2;
    this.y2 = y2;
    this.x3 = x3;
    this.y3 = y3;
    this.x4 = x4;
    this.y4 = y4;
    clr = fill;
    ogClr = fill;
    shapeType = "quad";
  }
  
  // triangle
  public Shape(int x1, int y1, int x2, int y2, int x3, int y3, color fill) {
    this.x1 = x1;
    this.y1 = y1;
    this.x2 = x2;
    this.y2 = y2;
    this.x3 = x3;
    this.y3 = y3;
    clr = fill;
    ogClr = fill;
    shapeType = "triangle";
  }
  
  // half circles
  public Shape(int x, int y, color fill) {
    x1 = x;
    y1 = y;
    clr = fill;
    ogClr = fill;
    shapeType = "halfCircle";
  }
  
  // lines
  public Shape(int x1, int y1, int x2, int y2, color strk, float strokeWeight) {
    this.x1 = x1;
    this.y1 = y1;
    this.x2 = x2;
    this.y2 = y2;
    this.strk = strk;
    ogStrk = strk;
    strkW = strokeWeight;
    shapeType = "line";
  }
  
  
  //-----------------------------------------------------------------------------
  
  // EFFECTS
  // stroke
  public void setStroke(color strokeColor, float strokeWeight) {
    strk = strokeColor;
    ogStrk = strk;
    strkW = strokeWeight;
  }
  
  // stroke w/ opacity
  // rgba is on a scale of 0-255
  public void setStroke(color strokeColor, int opacity, float strokeWeight) {
    strk = color(red(strokeColor), green(strokeColor), blue(strokeColor), opacity);
    ogStrk = strk;
    this.opacity = opacity;
    strkW = strokeWeight;
  }
  
  
  // sets fill w/ opacity
  // rgba is on a scale of 0-255
  public void setFill(color fillColor, int opacity) {
    clr = color(red(fillColor), green(fillColor), blue(fillColor), opacity);
    ogClr = clr;
    this.opacity = opacity;
  }
  
  
  //-----------------------------------------------------------------------------
   
  // DRAWS SHAPE
  public void display() {
    if (strkW > 0) {
      stroke(strk);
      strokeWeight(strkW);
    } else {
      noStroke();
    }
    
    if (shapeType.equals("circle")) {
      ellipseMode(CENTER);
      fill(clr);
      ellipse(x1, y1, w, h); //big circle touching big circle
    } else if (shapeType.equals("quad")) {
      fill(clr);
      quad(x1, y1, x2, y2, x3, y3, x4, y4);
    } else if (shapeType.equals("triangle")) {
      fill(clr);
      triangle(x1, y1, x2, y2, x3, y3);
    } else if (shapeType.equals("halfCircle")) {
      ellipseMode(CENTER);
      fill(clr);
      arc(x1, y1, 90, 92, PI, TWO_PI);
    } else if (shapeType.equals("line")) {
      strokeWeight(strkW);
      stroke(strk);
      line(x1, y1, x2, y2);
    } else {
      System.out.println("shapeType incorrectly inputted"); //error
    }
  }
 
  
  //-----------------------------------------------------------------------------
  
  //  INTERACTIVE METHOD(s?)
  
  // function that randomizes the color of fill & stroke
  public void randomColors() {
    // randomizes rgb values, but preserves opacity
    clr = color(random(255), random(255), random(255), opacity);
    strk = color(random(255), random(255), random(255), strkOp);
  }
  
  // function to reset colors to their original states from initialization
  public void resetColors() {
    clr = ogClr;
    strk = ogStrk; 
  }
  
  // function for mouse movement
  public void setPosition(int x, int y) {
    x1 = x;
    y1 = y;
  }
}
