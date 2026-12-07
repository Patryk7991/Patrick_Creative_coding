
float[] benchWeights = {
  50.0, 50.0, 55.0, 60.0, 65.0,
  70.0, 75.0, 75.0, 77.5, 80.0,
  85.0, 81.5, 82.0, 83.5, 85.0,
  85.5, 86.0, 87.0, 87.5, 88.0,
  87.5, 0.0, 0.0
};

int[] benchSets = {3, 3, 3};
int[] benchReps = {10, 8, 10};

String[] benchDates = {
  "Week 1", "Week 2", "Week 3",
  "Week 4", "Week 5", "Week 6",
  "Week 7", "Week 8", "Week 9",
  "Week 10", "Week 11", "Week 12",
  "Week 13", "Week 14", "Week 15",
  "Week 16", "Week 17", "Week 18",
  "Week 19", "Week 20", "Week 21",
  "Week 22", "Week 23"
};

String[] benchComments = {
  "Week 1: Felt comfortable with the weight",
  "Week 2: Form was improving",
  "Week 3: Struggled with the last few reps",
  "Week 4: decided to up the weight as I was getting comfortable",
  "Week 5: form was good but dipped slightly but overall very good",
  "Week 6: Performing reps was good however it was definitely too heavy for a second set",
  "Week 7: Assisted reps after the first one",
  "Week 8: worked on it independently no with no spotter through the week",
  "Week 9: only a 2.5kg difference but a lot of discomfort",
  "Week 10: Tried 80kg and ended very bad as I needed assistant reps after the first one",
  "Week 11: Failed the set was too heavy pushed too quick",
  "Week 12: 81.5kg was a bit of a struggle after the first rep and again I did need help",
  "Week 13: same as 81.5kg was good but did need a bit of help",
  "Week 14: 83.5kg felt as if I was fighting for dear life",
  "Week 15: Attempted my personal best again and failed again",
  "Week 16: I worked hard throughout the week even getting tips to help improve form even better and ended up hitting my goal :)",
  "Week 17: that form carried on and I ended up pushing through and succeeded on 86kg",
  "Week 18: no comment its just what I do",
  "Week 19: somehow! someway! I managed it but am i finished",
  "Week 20: MIRACLE",
  "Week 21: went down by 0.5kg as I just simply couldn't handle it despite trying to have a go at it",
  "Week 22: Had the flu so couldn't go to the gym, NOT A FAILURE ATTEMPT",
  "Week 23: Had the flu so couldn't go to the gym, NOT A FAILURE ATTEMPT"
};

// =======================================
// PREACHER CURL DATA
// =======================================

float[] preacherWeights = {
  20.0, 22.5, 25.0, 25.0, 26.0,
  27.5, 27.5, 27.5, 28.0, 28.5,
  28.5, 28.5, 30.0, 30.5, 30.0,
  31.0, 31.5, 31.5, 32.0, 33.0,
  32.0, 0.0, 0.0
};

String[] preacherDates = {
  "Week 1", "Week 2", "Week 3",
  "Week 4", "Week 5", "Week 6",
  "Week 7", "Week 8", "Week 9",
  "Week 10", "Week 11", "Week 12",
  "Week 13", "Week 14", "Week 15",
  "Week 16", "Week 17", "Week 18",
  "Week 19", "Week 20", "Week 21",
  "Week 22", "Week 23"
};

String[] preacherComments = {
  "Week 1: Knew I could do more however I wanted to perfecft the form as I just started the gym",
  "Week 2: Form is good, now its about slowly increasing the weight",
  "Week 3: good form with the weight still being comfortable",
  "Week 4: Stayed at 25kg preachers as I wasn't ready to move up 2.5kg to 27.5kg",
  "Week 5: went up 1kg just to test it and ended up preacher curling 26kg",
  "Week 6: I was absolutely ready with the form being good",
  "Week 7: stayed with 27.5kg and didn't move up as after the second set my arms were burning",
  "Week 8: same as week 7 it is slow progress as by the end of set 2 it was still burning but trying to work past it",
  "Week 9: finally moved up by 1kg with good form from observation",
  "Week 10: used two 0.25kg's to add 0.5kg as I didn't want to go up by 1kg as I knew I couldnt handle that",
  "Week 11: kept up with the weights at 28.5kg but it got progressively harder on my biceps",
  "Week 12: felt more comfortable last week than it did this week",
  "Week 13: thought after trying for weeks I could move up to 30kg It was an absolute struggle",
  "Week 14: 30.5kg why did I genuienly even bother it finished me",
  "Week 15: went back down to 30kg to focus on that and it ended up better which is what I shouldve done",
  "Week 16: went up to 31kg felt pretty comfortable with the weight and form was good",
  "Week 17: tried 31.5kg last few reps were a bit of a struggle but still managed",
  "Week 18: stayed at 31.5kg as i wanted to get more comfortable with the weight",
  "Week 19: moved up to 32kg felt alright at first but arms were burning by the second set",
  "Week 20: tried 33kg definitely struggled towards the end but overall getting stronger",
  "Week 21: went down as fatigue overall I would say was starting to affect me the most but we come back stronger hopefully",
  "Week 22: Had the flu so couldn't go to the gym, NOT A FAILURE ATTEMPT",
  "Week 23: Had the flu so couldn't go to the gym, NOT A FAILURE ATTEMPT"
};

// =======================================
// LEAF OBJECT ARRAY
// =======================================

Leaf[] leaves = new Leaf[100];

// =======================================
// SETUP
// =======================================

void setup() {
  size(1200, 900);

  // Bench press leaves - left side
  leaves[0] = new Leaf(250, 350);
  leaves[1] = new Leaf(210, 210);
  leaves[2] = new Leaf(260, 130);
  leaves[3] = new Leaf(340, 300);
  leaves[4] = new Leaf(370, 420);

  // Preacher curl leaves - right side
  leaves[5] = new Leaf(900, 350);
  leaves[6] = new Leaf(970, 210);
  leaves[7] = new Leaf(920, 130);
  leaves[8] = new Leaf(830, 300);
  leaves[9] = new Leaf(800, 420);
  for (int i = 10; i < 100; i++) {

    float angle = random(TWO_PI);
    float distance = sqrt(random(1));

    float x = 600 + cos(angle) * 300 * distance;
    float y = 300 + sin(angle) * 185 * distance;

    leaves[i] = new Leaf(x, y);
  } //this simply generates the additional 90 leaves so we can have 100 in total
}

// =======================================
// DRAW EVERYTHING
// =======================================

void draw() {
  background(230, 240, 230);

  // Green canopy - drawn first
  drawCanopy();

  // Main tree trunk
  drawTrunk();

  // Left main branches
  drawBranch(600, 620, 540, 540, 470, 500, 400, 450, 28);
  drawBranch(600, 540, 520, 450, 430, 380, 330, 320, 22);
  drawBranch(600, 500, 530, 390, 470, 300, 390, 220, 18);

  // Right main branches
  drawBranch(600, 620, 660, 540, 730, 500, 800, 450, 28);
  drawBranch(600, 540, 680, 450, 770, 380, 870, 320, 22);
  drawBranch(600, 500, 670, 390, 730, 300, 810, 220, 18);

  // Smaller left branches
  drawBranch(400, 450, 360, 420, 320, 390, 280, 360, 10);
  drawBranch(330, 320, 300, 290, 260, 250, 220, 220, 8);
  drawBranch(390, 220, 350, 200, 310, 170, 270, 140, 8);

  // Smaller right branches
  drawBranch(800, 450, 840, 420, 880, 390, 920, 360, 10);
  drawBranch(870, 320, 900, 290, 940, 250, 980, 220, 8);
  drawBranch(810, 220, 850, 200, 890, 170, 930, 140, 8);

  // Draw all leaf objects
  for (int i = 0; i < leaves.length; i++) {
    leaves[i].display();
  }
}

// =======================================
// GREEN CANOPY
// =======================================

void drawCanopy() {
  noStroke();

  // Main green canopy
  fill(34, 139, 34);
  ellipse(600, 300, 650, 420);

  // Left side of canopy
  fill(40, 150, 45);
  ellipse(380, 340, 360, 350);

  // Right side of canopy
  fill(40, 150, 45);
  ellipse(820, 340, 360, 350);

  // Upper left foliage
  fill(50, 160, 55);
  ellipse(450, 180, 350, 280);

  // Upper right foliage
  fill(50, 160, 55);
  ellipse(750, 180, 350, 280);
}

// =======================================
// MAIN TRUNK
// =======================================

void drawTrunk() {
  noStroke();
  fill(120, 75, 40);

  beginShape();

  // Left root and wider base
  vertex(525, 850);
  bezierVertex(550, 845, 560, 820, 565, 780);

  // Thicker, taller left side
  bezierVertex(575, 670, 570, 530, 570, 380);

  // Top of trunk
  vertex(630, 380);

  // Thicker right side
  bezierVertex(630, 530, 625, 670, 635, 780);

  // Right root
  bezierVertex(640, 820, 650, 845, 675, 850);

  // Bottom edge
  bezierVertex(640, 840, 620, 840, 600, 845);
  bezierVertex(580, 840, 560, 840, 525, 850);

  endShape(CLOSE);
}

// =======================================
// BRANCH METHOD
// =======================================

void drawBranch(float x1, float y1,
                float cx1, float cy1,
                float cx2, float cy2,
                float x2, float y2,
                float thickness) {

  noFill();
  stroke(120, 75, 40);
  strokeWeight(thickness);

  bezier(x1, y1, cx1, cy1, cx2, cy2, x2, y2);
}

// =======================================
// LEAF DRAWING METHOD
// =======================================

void drawLeaf(float x, float y, boolean hovered) {

  // Change colour when mouse is hovering
  if (hovered) {
    fill(255, 220, 80);
  } else {
    fill(80, 180, 70);
  }

  stroke(30, 100, 40);
  strokeWeight(1);

  beginShape();

  vertex(x, y);

  bezierVertex(
    x + 5, y - 12,
    x + 20, y - 12,
    x + 25, y
  );

  bezierVertex(
    x + 20, y + 12,
    x + 5, y + 12,
    x, y
  );

  endShape(CLOSE);

  line(x, y, x + 25, y);
}
// =======================================
// LEAF CLASS
// =======================================


class Leaf {

  float x;
  float y;

  // Constructor
  Leaf(float x, float y) {
    this.x = x;
    this.y = y;
  }

  // Check if mouse is over the leaf
  boolean isMouseOver() {
    return mouseX >= x && mouseX <= x + 25 &&
           mouseY >= y - 12 && mouseY <= y + 12;
  }

  // Display the leaf
  void display() {
    boolean hovered = isMouseOver();
    drawLeaf(x, y, hovered);
  }
}
