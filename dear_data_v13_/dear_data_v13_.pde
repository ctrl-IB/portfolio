Table data;
ArrayList<Firework> fireworks = new ArrayList<Firework>();

//timing for firework
int currentFirework = 0;
int lastLaunchTime = 0;
int launchInterval = 450;

//the star pos
float[] starX = new float[65];
float[] starY = new float[65];
float[] starSize = new float[65];

void setup() {
  size(1000, 700);
  randomSeed(10);

  // creating the star pos
  for (int i = 0; i < 65; i++) {
    starX[i] = random(width);
    starY[i] = random(height);
    starSize[i] = random(2, 5);
  }

  // loading the CSV
  data = loadTable("data.csv", "header");
  if (data == null) {
    println("ERROR: Could not load data.csv");
    exit();
    return;
  }
  println("CSV ROWS FOUND: " + data.getRowCount());

  // creating fireworks USING the data (the connection) and making sure its outputted in data order
  for (TableRow row : data.rows()) {
    String personName = row.getString("Name").trim();
    String personDate = row.getString("Date").trim();
    String personPlace = row.getString("Place").trim();
    String personGroup = row.getString("Group").trim();
    int personContactScale = row.getInt("ContactScale");
    String assignedType = getFireworkType(personPlace);
    fireworks.add(new Firework(personName, personDate, personPlace, personGroup, personContactScale, assignedType));
  }
  println("FIREWORK OBJECTS CREATED: " + fireworks.size());

  // printing every name of csv to see match
  for (int i = 0; i < fireworks.size(); i++) {
    Firework f = fireworks.get(i);
    println((i + 1) + ". " + f.name + " | " + f.place + " | " + f.group);
  }

  // launching firework imediately
  lastLaunchTime = millis() - launchInterval;
}

void draw() {
  //redrawing to clean
  noStroke();
  fill(8, 12, 35, 28);
  rect(0, 0, width, height);

  // drawing yellow + shaped stars
  for (int i = 0; i < 65; i++) {
    float s = starSize[i];
    fill(255, 230, 140);
    rect(starX[i] - s, starY[i] - s / 3, s * 2, s / 1.5);
    rect(starX[i] - s / 3, starY[i] - s, s / 1.5, s * 2);
  }

  // launching the next firework
  if (fireworks.size() > 0 && millis() - lastLaunchTime >= launchInterval) {
    Firework f = fireworks.get(currentFirework);
    f.start();
    println("LAUNCH " + (currentFirework + 1) + "/" + fireworks.size() + " | NAME: " + f.name);
    currentFirework++;

    // restarting the sequence after all fireworks have launched
    if (currentFirework >= fireworks.size()) {
      currentFirework = 0;
      println("ALL FIREWORKS HAVE LAUNCHED!");
    }
    lastLaunchTime = millis();
  }

  // updating all the fireworks = loop keeps active ones animating
  for (Firework f : fireworks) {
    f.updateAndDisplay();
  }
}

// assigning the type of firework from place on csv
String getFireworkType(String place) {
  String p = place.trim().toLowerCase();

  if (p.equals("whatsapp gc")) return "Whistler";
  if (p.equals("campus")) return "Sparkler";
  if (p.equals("lecture")) return "Comet";
  if (p.equals("freshers fair")) return "Peony";
  if (p.equals("big hello")) return "Fountain";
  if (p.equals("event")) return "Roman Candle";

  // anything unknow: default = peony
  println("UNMAPPED PLACE: " + place);
  return "Peony";
}

// same as above but for colour
color getGroupColour(String group) {
  String g = group.trim().toUpperCase();

  if (g.contains("ISOC")) return color(166, 107, 255); 
  if (g.startsWith("CS")) return color(140, 235, 255);
  if (g.startsWith("Staff")) return color(255, 192, 203);
  return color(255, 210, 120); // other groups use gold for now
}
