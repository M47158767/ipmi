PImage imag;
boolean girando = false;
float angulodeGiro = 0; 

float calcularVelocidad(float posMouseX, float posMouseY, float cx, float cy) {
  float distancia = dist(posMouseX, posMouseY, cx, cy);
  float velocidad = map(distancia, 0, 300, 0.15, 0.01);
  return velocidad;
}
// variables del cuadrado actual
float posX;
float posY;

float rotacion;


float grosorArriba;
float grosorAbajo;
float grosorDerecha;
float grosorIzquierda;



void setup(){

  size(800,400);

  imag = loadImage("obraOA.jpg");
strokeCap(SQUARE);
// ciclos FOR anidados
  int totalLineas = 0;
  for(int cuadrado = 1; cuadrado <= 9; cuadrado++){
    for(int lado = 1; lado <= 4; lado++){
      totalLineas = totalLineas + 1;
    }
  }
  println("Total de líneas a dibujar: " + totalLineas);
}




void draw(){

  background(210, 201, 192);



  // imagen de referencia

  image(imag,0,0,400,400);



  // separación

  stroke(0);

  strokeWeight(1);

  line(400,0,400,400);
  
   if (girando) {
   angulodeGiro += calcularVelocidad(mouseX, mouseY, 600, 200);
}
  

 




  dibujarOBRA(600,200,10);
 


}

void mousePressed() {
  girando = true;
}

void keyPressed() {
  if (key == 'r' || key == 'R') {
    girando = false;
    angulodeGiro = 0;
  }
}






void dibujarOBRA(float x, float y, int cantidad){



  pushMatrix();


  translate(x,y);



  for(int i = cantidad; i >= 1; i--){



    // tamaño del cuadrado

    float tam = i * (380.0 / cantidad);



    // configura este cuadrado

    patron(i);




    pushMatrix();



    // ubicación

    translate(posX,posY);



    // rotación

    rotate(rotacion);

if (i == 1){
  // cuadradito del medio negro
  noStroke();
  fill(21, 21, 21);
  rectMode(CENTER);
  pushMatrix();
  rotate(angulodeGiro);
   rect(0,0,tam * 0.9,tam* 0.9);
   popMatrix();
} else {
  dibujarCuadrado(tam);
}







    popMatrix();



  }



  popMatrix();



}






void dibujarCuadrado(float tam){
  float mitad = tam/2;
  stroke(21, 21, 21);

  // ARRIBA
  strokeWeight(grosorArriba);
  line(-mitad - grosorIzquierda/2, -mitad,
        mitad + grosorDerecha/2,  -mitad);

  // ABAJO
  strokeWeight(grosorAbajo);
  line(-mitad - grosorIzquierda/2, mitad,
        mitad + grosorDerecha/2,  mitad);

  // DERECHA
  strokeWeight(grosorDerecha);
  line(mitad, -mitad - grosorArriba/2,
       mitad,  mitad + grosorAbajo/2);

  // IZQUIERDA
  strokeWeight(grosorIzquierda);
  line(-mitad, -mitad - grosorArriba/2,
       -mitad,  mitad + grosorAbajo/2);
}
