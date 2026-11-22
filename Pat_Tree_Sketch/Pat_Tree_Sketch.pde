// BENCH PRESS DATA
 float[] benchWeights = {
   50.0, 50.0, 55.0, 60.0, 65.0,
   70.0, 75.0, 75.0, 77.5, 80.0,
   85.0, 81.5, 82.0, 83.5, 85.0
 };

 int[] benchSets = {3, 3, 3};
 int[] benchReps = {10, 8, 10};

 String[] benchDates = {
   "Week 1", "Week 2", "Week 3",
   "Week 4", "Week 5", "Week 6",
   "Week 7", "Week 8", "Week 9",
   "Week 10", "Week 11", "Week 12",
   "Week 13", "Week 14", "Week 15"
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
   "Week 15: Attempted my personal best again and failed again"
 };

 // ==========================================
 // PREACHER CURL DATA
 // ==========================================

 float[] preacherWeights = {
   20.0, 22.5, 25.0, 25.0, 26.0,
   27.5, 27.5, 27.5, 28.0, 28.5,
   28.5, 28.5, 30.0, 30.5, 30.0
 };

 String[] preacherDates = {
   "Week 1", "Week 2", "Week 3",
   "Week 4", "Week 5", "Week 6",
   "Week 7", "Week 8", "Week 9",
   "Week 10", "Week 11", "Week 12",
   "Week 13", "Week 14", "Week 15"
 };

 // Comments will be added later
 String[] preacherComments = new String[15];

 void setup() {
   size(1200, 900);
 }

 void draw() {
   background(230, 240, 230);

   // Main trunk
   stroke(120, 75, 40);
   strokeWeight(60);
   line(600, 820, 600, 450);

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

   // Test leaves on left - Bench press
   drawLeaf(250, 350);
   drawLeaf(210, 210);
   drawLeaf(260, 130);
   drawLeaf(340, 300);
   drawLeaf(370, 420);

   // Test leaves on right - Preacher curls
   drawLeaf(900, 350);
   drawLeaf(970, 210);
   drawLeaf(920, 130);
   drawLeaf(830, 300);
   drawLeaf(800, 420);
 }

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

 void drawLeaf(float x, float y) {
   fill(80, 180, 70);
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
