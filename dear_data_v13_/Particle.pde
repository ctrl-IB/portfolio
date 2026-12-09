class Particle {
  float x;
  float y;
  float vx;
  float vy;
  float alpha = 255;
  float particleSize;
  color particleColour;
  String type;

  //constructor
  Particle(float startX, float startY, float speedX, float speedY, color chosenColour, String chosenType) {
    x = startX;
    y = startY;
    vx = speedX;
    vy = speedY;
    particleColour = chosenColour;
    type = chosenType;
    particleSize = random(3, 6);
  }

  //updating movement
  void update() {
    x += vx;
    y += vy;

    vy += 0.035; // gravity
    vx *= 0.985; // slow down particles
    vy *= 0.985;
    alpha -= 1.5; // fade gradually
  }

  //displaying particle
  void display() {
    noStroke();
    fill(red(particleColour), green(particleColour), blue(particleColour), alpha);

    //the streaks for the comet and whistler type of firework
    if (type.equals("Comet") || type.equals("Whistler")) {
      stroke(red(particleColour), green(particleColour), blue(particleColour), alpha);
      strokeWeight(2);
      line(x, y, x - vx * 2, y - vy * 2);
      noStroke();
    } else {
      ellipse(x, y, particleSize, particleSize);
    }
  }
}
