class Firework {
  //using csv headings 
  String name, date, place, group;
  int contactScale;

  color fireworkColour;
  String type;

  float x, y, speed, targetY;

  // stating whether its on page or not
  boolean started = false;
  boolean exploded = false;
  int labelFrames = 0; // name visibility

  ArrayList<Particle> particles = new ArrayList<Particle>();

  //controls for roman fireworks
  int burstCount = 0;
  int nextBurstTime = 0;

  //constructor for individual values
  Firework(String personName, String personDate, String personPlace, String personGroup, int personContactScale, String assignedType) {
    name = personName;
    date = personDate;
    place = personPlace;
    group = personGroup;
    contactScale = constrain(personContactScale, 1, 10);
    type = assignedType;
    fireworkColour = getGroupColour(group);
  }

  //picks random launch location and shoots firework
  void start() {
    started = true;
    exploded = false;
    particles.clear();
    burstCount = 0;
    nextBurstTime = 0;
    labelFrames = 0;

    x = random(100, width - 100);
    y = height;
    speed = random(3, 7);
    targetY = random(height * 0.20, height * 0.45);
  }

  //launching firework
  void launch() {
    if (type.equals("Whistler")) x += sin(frameCount * 0.3) * 1.5; // zigzag
    y -= speed;

    if (type.equals("Comet") || (type.equals("Whistler") && frameCount % 3 == 0)) {
      float spread = type.equals("Comet") ? 0.5 : 1;
      particles.add(new Particle(x, y, random(-spread, spread), random(0.5, 2), fireworkColour, type));
    }

    if (y <= targetY) explode();
  }

  //exploding the firework
  void explode() {
    exploded = true;
    labelFrames = 140;
    createBurst();

    if (type.equals("Roman Candle")) {
      burstCount = 1;
      nextBurstTime = millis() + 250;
    }
  }

  //particle explosion
  void createBurst() {
    int particleCount = (int)map(contactScale, 1, 10, 20, 120);
    if (type.equals("Sparkler")) particleCount = (int)(particleCount * 0.45);
    if (type.equals("Roman Candle")) particleCount /= 3;

    for (int i = 0; i < particleCount; i++) {
      float angle = type.equals("Fountain") ? random(PI + 0.25, TWO_PI - 0.25) : random(TWO_PI); // fountain only goes upwards
      float particleSpeed = random(2, 4 + contactScale * 0.4);
      if (type.equals("Sparkler")) particleSpeed *= 0.55;
      particles.add(new Particle(x, y, cos(angle) * particleSpeed, sin(angle) * particleSpeed, fireworkColour, type));
    }
  }

  //having name above firework IMPORTANT TO EXPLAIN
  void drawLabel(float offset) {
    textAlign(CENTER);
    textSize(16);
    fill(255, 230, 140);
    text(name, x, y - offset);
  }

  //updating and showing 
  void updateAndDisplay() {
    if (!started) return;
    boolean roman = type.equals("Roman Candle");

    //moving the firework
    if (!exploded) {
      launch();
      if (!exploded) {
        noStroke();
        fill(fireworkColour);
        ellipse(x, y, 7, 7);
        drawLabel(18);
      }
    }

    //more explosions for roman firework
    if (roman && exploded && burstCount < 3 && millis() >= nextBurstTime) {
      createBurst();
      burstCount++;
      nextBurstTime = millis() + 250;
    }

    updateParticles();

    //displaying name for a bit after explosion
    if (exploded && labelFrames > 0) {
      drawLabel(22);
      labelFrames--;
    }

    //finishing after explosoin
    if (exploded && particles.size() == 0 && labelFrames <= 0 && (!roman || burstCount >= 3)) started = false;
  }

  //updating particles using for loop
  void updateParticles() {
    for (int i = particles.size() - 1; i >= 0; i--) {
      Particle p = particles.get(i);
      p.update();
      p.display();
      if (p.alpha <= 0) particles.remove(i);
    }
  }
}
