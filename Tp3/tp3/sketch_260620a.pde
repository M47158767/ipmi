//https://youtu.be/ljENtrJBE5I/
PImage imag;
boolean girando = false;
float angulodegiro = 0;

void setup() {
  size(800, 400);
  imag = loadImage("obraOA.jpg");
}
float calcularZoom(float x, float y) {
  if (x < 400) return 1.0;
  float distancia = dist(x, y, 600, 220);
  return map(distancia, 0, 200, 1.4, 1.0);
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
    angulodegiro += 0.05;
  }
  float zoom = calcularZoom(mouseX, mouseY);
  dibujarOBRA(600, 220, 19, zoom, angulodegiro);
}

void dibujarOBRA(float x, float y, int cantidad, float zoom, float angCentro) {
  pushMatrix();
  translate(x, y);
  float tamMax = 180.0;
  float giroentrecapas = 0.035;
  float espaciado = (tamMax * 2) / cantidad;

  for (int i = cantidad; i >= 1; i--) {
    float tam = espaciado * i;
    float girocapas = 0;
    for (int j = i; j < cantidad; j++) {
      girocapas += giroentrecapas;
    }

    float factorZoom = map(tam, 0, tamMax * 2, zoom, 2.0 - zoom);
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
      rotate(angCentro);
      rect(0, 0, tam * factorZoom, tam * factorZoom);
      popMatrix();
    } else {
      rect(0, 0, tam * factorZoom, tam * factorZoom);
    }
    popMatrix();
  }
  popMatrix();
}
