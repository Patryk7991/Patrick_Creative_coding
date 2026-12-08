
Table gymData;

Leaf[] leaves = new Leaf[100];

// =======================================
// SETUP
// =======================================

void setup() {
  size(1200, 900);

  // Load workout data from CSV
  gymData = loadTable("Gym_Data.csv", "header");

  // Check that the CSV has loaded
  if (gymData == null) {
    println("ERROR: Could not load Gym_Data.csv");
    exit();
    return;
  }

  println("CSV loaded successfully!");
  println("Total workout entries: " + gymData.getRowCount());

  // Original bench press leaves (left)
  leaves[0] = new Leaf(250, 350);
  leaves[1] = new Leaf(210, 210);
  leaves[2] = new Leaf(260, 130);
  leaves[3] = new Leaf(340, 300);
  leaves[4] = new Leaf(370, 420);

  // Original preacher curl leaves (right)
  leaves[5] = new Leaf(900, 350);
  leaves[6] = new Leaf(970, 210);
  leaves[7] = new Leaf(920, 130);
  leaves[8] = new Leaf(830, 300);
  leaves[9] = new Leaf(800, 420);

  // Generate the remaining 90 leaves
  for (int i = 10; i < leaves.length; i++) {

    // Generate a random angle
    float angle = random(TWO_PI);

    // Calculate a random distance from the centre
    float distance = sqrt(random(1));

    // Calculate leaf coordinates
    float x = 600 + cos(angle) * 300 * distance;
    float y = 300 + sin(angle) * 185 * distance;

    // Create a new leaf object
    leaves[i] = new Leaf(x, y);
  }

  // =======================================
  // CONNECT CSV DATA TO LEAVES
  // =======================================

  int benchNumber = 0;
  int preacherNumber = 0;

  // Read each row from the CSV
  for (int i = 0; i < gymData.getRowCount(); i++) {

    TableRow workout = gymData.getRow(i);

    String exercise = workout.getString("Exercise");

    if (exercise == null) {
      continue;
    }

    exercise = trim(exercise).toLowerCase();

    int leafPosition = -1;

    // Connect bench press records
    if (exercise.startsWith("bench")) {

      if (benchNumber >= 50) {
        println("Extra bench press entry at CSV row " + (i + 2));
        continue;
      }

      if (benchNumber < 5) {
        leafPosition = benchNumber;
      } else {
        leafPosition = benchNumber + 5;
      }

      benchNumber++;
    }

    // Connect preacher curl records
    else if (exercise.startsWith("preacher")) {

      if (preacherNumber >= 50) {
        println("Extra preacher curl entry at CSV row " + (i + 2));
        continue;
      }

      if (preacherNumber < 5) {
        leafPosition = preacherNumber + 5;
      } else {
        leafPosition = preacherNumber + 50;
      }

      preacherNumber++;
    }

    // Store the CSV row index inside the leaf
    if (leafPosition >= 0 && leafPosition < leaves.length) {
      leaves[leafPosition].setWorkout(i);
    }
  }

  println("Bench press entries connected: " + benchNumber);
  println("Preacher curl entries connected: " + preacherNumber);
}

// =======================================
// DRAW EVERYTHING
// =======================================

void draw() {
  background(230, 240, 230);

  // Green canopy behind the tree
  drawCanopy();

  // Main trunk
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

  // Draw all 100 leaves
  for (int i = 0; i < leaves.length; i++) {
    leaves[i].display();
  }

  // Display workout information on hover
  // Check the last-drawn leaves first
  for (int i = leaves.length - 1; i >= 0; i--) {

    if (leaves[i].isMouseOver()) {

      if (leaves[i].rowIndex != -1) {
        leaves[i].showInfo();
      }

      break;
    }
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

  // Left side
  fill(40, 150, 45);
  ellipse(380, 340, 360, 350);

  // Right side
  fill(40, 150, 45);
  ellipse(820, 340, 360, 350);

  // Upper left
  fill(50, 160, 55);
  ellipse(450, 180, 350, 280);

  // Upper right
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

  // Left root and base
  vertex(525, 850);
  bezierVertex(550, 845, 560, 820, 565, 780);

  // Left side of trunk
  bezierVertex(575, 670, 570, 530, 570, 380);

  // Top of trunk
  vertex(630, 380);

  // Right side of trunk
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

void drawLeaf(float x, float y, boolean hovered,
              boolean missed, boolean highWeight,
              boolean decorative) {

 
  // All leaves start green
  if (!hovered) {
    fill(80, 180, 70);

  } else if (missed) {
    fill(220, 70, 70);      // Red when hovering over missed workouts

  } else if (highWeight) {
    fill(20, 115, 45);      // Dark green when hovering over high weights

  } else if (decorative) {
    fill(255, 220, 80);     // Yellow for decorative leaves

  } else {
    fill(230, 172, 81);     // Orange when hovering over lower weights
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

  // Stores the linked CSV row
  // -1 means no workout has been assigned
  int rowIndex = -1;

  // Constructor
  Leaf(float x, float y) {
    this.x = x;
    this.y = y;
  }

  // Connect this leaf to a CSV row
  void setWorkout(int index) {
    rowIndex = index;
  }

  // Check if the mouse is over the leaf
  boolean isMouseOver() {

    return mouseX >= x && mouseX <= x + 25 &&
           mouseY >= y - 12 && mouseY <= y + 12;
  }

  // =======================================
  // DRAW LEAF AND CHECK COLOUR
  // =======================================

  
void display() {

  boolean hovered = isMouseOver();
  boolean missed = false;
  boolean highWeight = false;
  boolean decorative = rowIndex == -1;

  // Check the workout linked to this leaf
  if (!decorative && gymData != null) {

    TableRow workout = gymData.getRow(rowIndex);

    String weightText = workout.getString("WeightKg");
    String status = workout.getString("Status");
    String exercise = workout.getString("Exercise");

    if (weightText == null) weightText = "";
    if (status == null) status = "";
    if (exercise == null) exercise = "";

    float weight = parseFloat(trim(weightText));

    // Check for missed workouts or zero weight
    missed = status.trim().equalsIgnoreCase("Missed") ||
             Float.isNaN(weight) || weight <= 0;

    // Check for higher lifting weights
    if (!missed) {

      if (exercise.toLowerCase().startsWith("bench")
          && weight >= 90) {
        highWeight = true;
      }

      if (exercise.toLowerCase().startsWith("preacher")
          && weight >= 33) {
        highWeight = true;
      }
    }
  }

  // Draw the leaf with its correct colour
  drawLeaf(x, y, hovered, missed, highWeight, decorative);
}


  // =======================================
  // DISPLAY INFORMATION FROM CSV
  // =======================================

  void showInfo() {

    if (rowIndex == -1 || gymData == null) {
      return;
    }

    // Get the workout linked to this leaf
    TableRow workout = gymData.getRow(rowIndex);

    String exercise = workout.getString("Exercise");
    String week = workout.getString("Week");
    String weight = workout.getString("WeightKg");
    String comment = workout.getString("Comment");
    String status = workout.getString("Status");

    // Handle empty cells
    if (exercise == null) exercise = "";
    if (week == null) week = "";
    if (weight == null) weight = "";
    if (comment == null) comment = "";
    if (status == null) status = "";

    weight = trim(weight);
    status = trim(status);

    // =======================================
    // INFORMATION BOX
    // =======================================

    pushStyle();

    fill(255, 255, 245);
    stroke(50, 100, 50);
    strokeWeight(2);

    rect(30, 680, 550, 175, 12);

    fill(30);

    // Exercise and week
    textSize(19);
    text(exercise + " - " + week, 45, 710);

    // Weight information
    textSize(16);

    if (status.equalsIgnoreCase("Missed") ||
        weight.equals("") ||
        weight.equals("0") ||
        weight.equals("0.0") ||
        weight.equals("0.00")) {

      text("No workout recorded", 45, 740);

    } else {

      text("Weight: " + weight + " kg", 45, 740);
    }

    // Display workout status
    textSize(13);

    if (status.equals("")) {
      text("Status: Not specified", 45, 763);
    } else {
      text("Status: " + status, 45, 763);
    }

    // Workout comment
    textSize(14);
    text(comment, 45, 779, 510, 70);

    popStyle();
  }
}
