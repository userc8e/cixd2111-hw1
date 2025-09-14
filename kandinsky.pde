// defining major colors that are commonly used throughout canvas
color none = color(255,255,255,0); //alpha = 0
color offWhite = color(238, 233, 211);
color white = color(249,249,248);
color pink = color(237, 183, 204);
color coral = color(232,142,148);
color darkRed = color(158, 0, 24);
color red = color(255, 3, 0);
color orange = color(227, 104, 75);
color yellow = color(250, 204, 85);
color neonYellow = color(250, 233, 105);
color gold = color(219, 173, 0);
color brownGreen = color(149,124,58);
color lightBlue = color(73, 153, 214);
color deepBlue = color(49,94,164);
color bluePurple = color(66,57,131);
color purple = color(122, 63, 191);
color redPurple = color(56,21,81);
color brown = color(139,87,7);
color lightGrey = color(133,133,147);
color black = color(0, 1, 0);

// list that holds all shapes
ArrayList<Shape> shapes = new ArrayList<Shape>();

// shape for mouse interactivity
Shape mouseShape;


void setup() {
  size(1005, 700);
  colorMode(RGB, 255);
  background(offWhite);
  
  //  DECLARATION OF ALL SHAPES
  
  // BIG TOP LEFT CORNER CIRCLE
  Shape c1 = new Shape(185, 210, 110, yellow);
  shapes.add(c1);
  
  // orange outline of black circle
  Shape c2 = new Shape(115, 120, 235, coral);
  c2.setStroke(orange, 7);
  shapes.add(c2);
  
  // red circle
  Shape c3 = new Shape(185, 210, 80, red);
  shapes.add(c3);
  
  // black circle
  Shape c4 = new Shape(115, 120, 200, black);
  shapes.add(c4);
  
  // purple circle inside black circle
  Shape c5 = new Shape(115, 120, 100, redPurple);
  shapes.add(c5);
  //filter(BLUR, 0); //might not use - too laggy
  
  
  
  // BIG TRIANGLE
  Shape t1 = new Shape(300, 900, 560, 20, 900, 1100, pink);
  shapes.add(t1);

  

  // MEDIUM CIRCLE ON LEFT
  Shape c6 = new Shape(110, 530, 120, lightBlue); //outer circle
  c6.setFill(lightBlue, 200);
  c6.setStroke(purple, 180, 10);
  shapes.add(c6);
  
  Shape c7 = new Shape(110, 530, 80, yellow); //inner circle
  c7.setStroke(black, 1.5);
  shapes.add(c7);
  
  
  
  // SMALL CIRCLE BY TRIANGLE BOTTOM LEFT
  Shape c8 = new Shape(340, 615, 75, coral); //outer circle
  c8.setFill(coral, 185);
  c8.setStroke(neonYellow, 250, 8); 
  shapes.add(c8);
  
  Shape c9 = new Shape(337, 612, 55, deepBlue); //inner circle
  shapes.add(c9);
  
  // lines by the small circle
  Shape l1 = new Shape(220, 630, 375, 535, black, 1.25); //top diagonal line
  shapes.add(l1);
  
  Shape l2 = new Shape(255, 675, 365, 566, black, .75);
  shapes.add(l2);
  
  Shape l3 = new Shape(355, 560, 455, 563, black, .75);
  shapes.add(l3);
  
  Shape l4 = new Shape(365, 580, 460, 578, black, .75);
  shapes.add(l4);
  
  
  
  // HALF CIRCLES ON HORIZON
  Shape hc1 = new Shape(425, 500, white);
  hc1.setStroke(bluePurple, 3);
  shapes.add(hc1);
  
  Shape hc2 = new Shape(518, 500, white);
  hc2.setStroke(brownGreen, 3);
  shapes.add(hc2);
  
  Shape hc3 = new Shape(611, 500, white);
  hc3.setStroke(red, 3.75);
  shapes.add(hc3);
  
  Shape hc4 = new Shape(704, 500, white);
  hc4.setStroke(lightGrey, 2.75);
  shapes.add(hc4);
  
  // half circles under triangle
  Shape hc5 = new Shape(459, 550, none);
  hc5.setStroke(orange, 2.75);
  shapes.add(hc5);
  
  Shape hc6 = new Shape(552, 550, none);
  hc6.setStroke(lightGrey, 2);
  shapes.add(hc6);
  
  Shape hc7 = new Shape(612, 595, none);
  hc7.setStroke(brown, 1.5);
  shapes.add(hc7);
  
  Shape hc8 = new Shape(660, 640, none);
  hc8.setStroke(brownGreen, 1.5);
  shapes.add(hc8);
  
  
  // half line of triangl
  Shape l5 = new Shape(564, 466, 572, 900, black, 1.5);
  shapes.add(l5);

  
  
  
  // BOTTOM RIGHT CORNER DETAILS
  // grey circle next to triangle
  Shape c10 = new Shape(850, 630, 100, lightGrey);
  c10.setFill(lightGrey, 240);
  shapes.add(c10);
  
  // yellow triangle on top of grey circle
  Shape t2 = new Shape(827, 500, 775, 590, 870, 620, gold);
  t2.setFill(gold, 160);
  shapes.add(t2);
  
  // tiny red quadrilateral at the bottom
  Shape q1 = new Shape(895, 650, 925, 647, 925, 673, 896, 671, darkRed);
  q1.setStroke(black, 2);
  shapes.add(q1);
  
  // purple circle on bottom right triangle line
  Shape c11 = new Shape(730, 570, 55, purple);
  shapes.add(c11);
  
  // lines
  Shape l6 = new Shape(670, 570, 840, 570, black, .75); //intersecting line
  //l6.setStroke(black, .75);
  shapes.add(l6);
  
  Shape l7 = new Shape(705, 630, 835, 630, black, .75); //bottom line
  //l7.setStroke(black, .75);
  shapes.add(l7);
  
  
  
  // BIG TRIANGLE OUTLINE
  Shape l8 = new Shape(387, 611, 560, 20, black, 1.5); //left line
  //l8.setStroke(black, 1.5);
  shapes.add(l8);
  
  Shape l9 = new Shape(760, 661, 560, 20, black, 1.5); //right line
  //l9.setStroke(black, 1.5);
  shapes.add(l9);
  
  
  
  // horizon line
  Shape l10 = new Shape(255, 500, 825, 500, black, 1.5);
  shapes.add(l10);
  
  Shape l11 = new Shape(650, 400, 835, 615, black, 3); //big diagonal right line
  shapes.add(l11);
  
  
  
  // initializes mouseShape
  // moves when ur mouse moves
  mouseShape = new Shape(mouseX, mouseY, 50, white);
  shapes.add(mouseShape);
}


void keyPressed() {
  for (Shape s : shapes) {
    background(color(random(255), random(255), random(255)));
    s.randomColors();
  }
}

void keyReleased() {
  for (Shape s : shapes) {
    background(offWhite);
    s.resetColors(); 
  }
}


void draw() {
  // resets canvas after an interaction occurs
  for (Shape s : shapes) {
    s.display();
  }
  
  // mouse movement
  mouseShape.setPosition(mouseX, mouseY);
  
  
  
}
