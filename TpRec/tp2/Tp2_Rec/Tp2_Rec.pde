PImage imagen1, imagen2, imagen3, imagen4, imagen5, imagen6;
PFont miFuente;

int pantalla = 1;
int frameInicio = 0;
int intervaloFrames = 300;

float xPantalla4 = 700;
float xPantalla5 = -300;
float yPantalla1 = 480;
float xPantalla1 = -300; //inicio texto pantalla 1
float yPantalla2 = -50; //inicio texto pantalla 2
float xPantalla3 = -300;
float yPantalla3 = -100;
float tamanioPantalla5 = 5;
float yPantalla6 = -100;

void reiniciarPresentacion(){

  pantalla = 1;
  yPantalla1 = 480;
  yPantalla2 = -50;
  xPantalla3 = -300;
  yPantalla3 = -100;
  xPantalla4 = 700;
  xPantalla5 = -300;
  tamanioPantalla5 = 5;
  yPantalla6 = -100;
  frameInicio = frameCount;
}

boolean mouseSobreBotonRestart() {
  return (mouseX >= 540 && mouseX <= 620 && mouseY >= 420 && mouseY <= 470);
}

void dibujarBotonRestart() {
  fill(255);
  rect(540, 420, 80, 50);
  fill(0);
  textAlign(CENTER);
  textSize(14);
  text("Restart", 580, 445);
}
void setup () {
  size(640, 480);

  //FUENTE Y IMAGENES
  miFuente = loadFont("fuente1.vlw");
  textFont(miFuente);

  imagen1 = loadImage("imagen1.jpg");
  imagen2 = loadImage("imagen2.jpg");
  imagen3 = loadImage("imagen3.jpg");
  imagen4 = loadImage("imagen4.jpeg");
  imagen5 = loadImage("imagen5.jpg");
  imagen6 = loadImage("imagen6.jpg");
  //TEXTOS

  frameInicio = frameCount;
}

void draw() {
  background(0);

  if (pantalla == 1) {
    image(imagen1, 0, 0, width, height);
  } else if (pantalla == 2) {
    image(imagen2, 0, 0, width, height);
  } else if (pantalla == 3) {
    image(imagen3, 0, 0, width, height);
  } else if (pantalla == 4) {
    image(imagen4, 0, 0, width, height);
  } else if (pantalla == 5) {
    image(imagen5, 0, 0, width, height);
  } else if (pantalla == 6) {
    image(imagen6, 0, 0, width, height);
    dibujarBotonRestart();
  }

  if (pantalla == 1) {
    
    
    textAlign(CENTER);
    textSize(22);
    fill(0);
    text("Attack on Titan cuenta la historia de una humanidad", width / 2, yPantalla1);
    text("que vive protegida detras de enormes murallas, afuera...", width / 2, yPantalla1 + 60);
    text("habitan los titanes, gigantes que atacan y devoran a las personas", width / 2, yPantalla1 +120);
    if (yPantalla1 > 200) {
      yPantalla1 -= 1.5;
    }
  }


  if (pantalla == 2) {
   
    fill(175);
    textAlign(CENTER);
    textSize(20);
    text("Un dia aparece el Titan colosal y destruye una de las murallas", width / 2, yPantalla2);
    text("Los titanes invaden la ciudad y Eren pierde a su madre durante el ataque", width / 2, yPantalla2 + 60);

    if (yPantalla2 < 200) {
      yPantalla2 += 2;
    }
  }


  if (pantalla == 3) {
    
    fill(0);
    textAlign(LEFT);
    textSize(22);
    text("Eren, Mikasa y Armin se unen al Cuerpo de exploracion", xPantalla3, yPantalla3);
    text("Alli entrenan para defender la humanidad", xPantalla3, yPantalla3 + 60);

    
    if (xPantalla3 < width / 2 - 250) {
      xPantalla3 += 2;
    }
    if (yPantalla3 < height / 2 - 60) {
      yPantalla3 += 2;
    }
  }

  if (pantalla == 4) {

    fill(0);
    textAlign(LEFT);
    textSize(23);
    text("Eren descubre que puede transformarse en un titan.", xPantalla4, 200);
    text("Cambia la guerra y hay muchas dudas sobre su origen.", xPantalla4, 260);

    if (xPantalla4 > width / 2 - 250) {
      xPantalla4 -= 5;
    }
  }

if (pantalla == 5) {

    fill(255);
    textAlign(CENTER);
    textSize(tamanioPantalla5);
    text("Con el paso del tiempo descubren que el mundo es mas grande de lo que imaginaban.", width / 2, 200);
    text("Tambien salen a la luz secretos de los titanes y el pasado de la humanidad", width / 2, 260);
    if (tamanioPantalla5 < 17) {
      tamanioPantalla5 += 0.4;
    }
  }
  

if (pantalla == 6) {
 
  fill(0);
  textAlign(CENTER);
  textSize(18);
  text("La historia muestra el enfrentamiento entre la libertad y el odio. Eren...", width / 2, yPantalla6);
  text("toma decisiones dificiles que cambian el destino de todos, con un final impactante", width / 2, yPantalla6 + 60);

  if (yPantalla6 < 200) {
    yPantalla6 += 2;
  }
   dibujarBotonRestart();
}

if (pantalla < 6 && frameCount - frameInicio > intervaloFrames) {
  pantalla++;
  frameInicio = frameCount;
}
}
void mouseClicked() {
  
  if (pantalla == 6 && mouseSobreBotonRestart()) {
     reiniciarPresentacion();
     
  }
}
   
