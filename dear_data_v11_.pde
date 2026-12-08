
Table data;

ArrayList<Firework> fireworks = new ArrayList<Firework>();

void setup() {
  size(1000, 700);

  data = loadTable("data.csv", "header");

  // Create a Firework object for every CSV row
  for (TableRow row : data.rows()) {
    Firework f = new Firework(row);
    fireworks.add(f);
  }

  println("Firework objects created: " + fireworks.size());
  println("Number of data points: " + data.getRowCount());

  // Print entire CSV to console
  for (TableRow row : data.rows()) {

    println(
      row.getString("Name") + " | " +
      row.getString("Date") + " | " +
      row.getString("Place") + " | " +
      row.getString("Group") + " | " +
      row.getInt("ContactScale")
      );
  }

  println("Total data points: " + data.getRowCount());
}

void draw() {
  background(8, 12, 35);

  // Random stars --> using iteration to create a random placement each time for a "diff location"
  randomSeed(10);

  for (int i = 0; i < 65; i++) {
    float x = random(width);
    float y = random(height);
    float s = random(2, 5);

    fill(255, 230, 140);
    noStroke();
    rect(x - s, y - s/3, s * 2, s/1.5);
    rect(x - s/3, y - s, s/1.5, s * 2);
  }
}
