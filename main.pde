//this code makes an animation of the moving ball

//variables to arrange the speed frame rate and number of frames
int currentFrame = 0;
int numFrames = 10;
int x = 0;
float circleX = 0;
float xspeed = 10;
PImage[] images = new PImage[numFrames];

void setup() {
  //frame rate is 10 frames per second
  size(400, 400);
  frameRate(10);

} 
 
void draw() { 
  background(0);
  fill(#D63232);
  //makes new frames by increasing the value of currentFrame variable
  currentFrame = (currentFrame+1) % numFrames;  
  
  //the ellipse moves on screen vertically
  ellipse (width/3, circleX, 32, 32);
  circleX=circleX+xspeed;
  if (circleX>=width || circleX<=0){
  xspeed=xspeed*-1;
  }
  //saves the frames as pngs
  saveFrame("frame-####.png");
}


//Hanna ve Eda helped me
