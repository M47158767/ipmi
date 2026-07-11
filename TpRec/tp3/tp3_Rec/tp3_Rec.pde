PImage imag;
boolean girando = false;
float angulodegiro = 0;

void setup() {
  size(800, 400);
  imag = loadImage("obraOA.jpg");
}

void mousePressed() {
  girando = true;
}

void keyPressed() {
  if (key == 'r' || key == 'R') {
    girando = false;
    angulodegiro = 0;
  }
}

void draw() {
  background(0);

  image(imag, 0, 0, 400, 400);

  stroke(60);
  strokeWeight(1);
  line(400, 0, 400, 400);

  if (girando) {
    angulodegiro += velocidadGiro(600,200);
  }

  dibujarOBRA(600, 200, 19, angulodegiro);
}

void dibujarOBRA(float x, float y, int cantidad, float angCentro) {

  pushMatrix();
  translate(x, y);

  float tamMax = 198.0;
  float giroentrecapas = 0.035;
  float espaciado = (tamMax * 2) / cantidad;


  for (int i = cantidad; i >= 1; i--) {

    float tam = espaciado * i;

    float girocapas = 0;
    for (int j = i; j < cantidad; j++) {
      girocapas += giroentrecapas;
    }

    pushMatrix();

    rotate(girocapas);

    noStroke();

    if (i % 2 == 0) {
      fill(240);
    } else {
      fill(20);
    }

    rectMode(CENTER);

    if (i == 1) {
      pushMatrix();
      rotate(angulodegiro);
      rect(0, 0, tam, tam);
      popMatrix();
    } else {
      rect(0, 0, tam, tam);
    }

    popMatrix();
  }

  popMatrix();
}

float velocidadGiro(float x, float y) {

  float distancia = dist(mouseX, mouseY, x, y);

  distancia = constrain(distancia, 0, 250);

  return map(distancia, 250, 0, 0.02, 0.12);

}
