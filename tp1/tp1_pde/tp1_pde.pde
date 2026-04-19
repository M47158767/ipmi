PImage img;

void setup(){
  size(800,400);
  img = loadImage("imagen1.jpg");
}

void draw(){
background(237,211,153);
textSize(30);
fill(255);
text(mouseX + " - " + mouseY, mouseX, mouseY);
image(img, 0, 0, 400, 400);
strokeWeight(1);
line(404,5,404,396);
line(404,5,796,5);
line(796,5,796,396);
line(404,396,796,396);
noFill();
ellipse(600,200,396,396);

//cara
ellipse(600,50,50,50);
beginShape();
curveVertex(607,74);
curveVertex(624,90);
curveVertex(643,85);
curveVertex(640,74);
endShape();
beginShape();
curveVertex(589,74);
curveVertex(576,90);
curveVertex(557,82);
curveVertex(577,74);
endShape();
line(576,90,539,94);
line(624,90,659,94);
line(626,90,612,75);
line(574,90,588,75);
rect(453,94,86,10);
rect(659,94,86,10);

//piernas
line(709,355,639,216);
line(639,216,628,278);
line(628,278,679,363);
line(628,278,634,385);
line(634,385,650,386);

//entrepierna
line(628,278,604,238);
line(604,238,607,392);
line(580,278,604,238);
line(580,278,536,371);
line(580,278,573,216);
line(549,276,510,362);
line(510,362,573,216);
line(580,276,580,392);


//torso
beginShape();
curveVertex(561,96);
curveVertex(539,104);
curveVertex(564,159);
curveVertex(570,144);
endShape();
beginShape();
curveVertex(574,109);
curveVertex(564,159);
curveVertex(561,186);
curveVertex(582,179);
endShape();
line(573,216,561,186);
beginShape();
curveVertex(626,108);
curveVertex(659,104);
curveVertex(642,159);
curveVertex(638,159);
endShape();
beginShape();
curveVertex(662,151);
curveVertex(642,159);
curveVertex(649,183);
curveVertex(670,175);
endShape();

line(649,183,639,216);


//ojos
fill(0);
ellipse(590,41,5,5);
ellipse(610,41,5,5);
//boca
beginShape();
curveVertex(593,60);
curveVertex(593,53);
curveVertex(605,53);
curveVertex(605,60);
endShape();

beginShape();
curveVertex(561,125);
curveVertex(558,133);
curveVertex(581,133);
curveVertex(582,124);
endShape();

ellipse(572,127,3,3);

beginShape();
curveVertex(644,128);
curveVertex(639,133);
curveVertex(619,133);
curveVertex(621,126);
endShape();

ellipse(626,127,3,3);

//braz0

beginShape();
curveVertex(550,92);
curveVertex(557,83);
curveVertex(498,46);
curveVertex(491,50);
endShape();
beginShape();
curveVertex(542,82);
curveVertex(540,94);
curveVertex(485,66);
curveVertex(488,57);
endShape();
beginShape();
curveVertex(638,74);
curveVertex(643,84);
curveVertex(700,46);
curveVertex(720,68);
endShape();
beginShape();
curveVertex(656,87);
curveVertex(659,94);
curveVertex(710,67);
curveVertex(706,62);
endShape();

//pelo
arc(600,33,50,40,PI,TWO_PI);
textSize(30);
fill(255);
text(mouseX + " - " + mouseY, mouseX, mouseY);
fill(0);
ellipse(570,55,5,30);
ellipse(570,45,8,20);
ellipse(575,35,6,15);
ellipse(575,66,8,10);
ellipse(578,76,10,10);
ellipse(575,76,7,15);
ellipse(622,76,13,15);
ellipse(628,70,10,30);
ellipse(632,42,7,30);
ellipse(625,30,10,16);
//manos
line(498,46,500,54);
line(500,54,486,47);
line(486,47,495,57);
line(495,57,485,52);
line(482,52,491,60);
line(491,60,478,58);
line(478,58,485,66);
line(700,47,698,55);
line(698,55,712,49);
line(712,49,702,59);
line(702,59,715,54);
line(715,54,706,62);
line(706,62,720,62);line(720,62,710,67);
//pies

line(709,354,722,354);
line(680,363,713,364);
line(650,387,664,387);
line(510,362,490,365);
line(535,371,507,375);
line(580,391,543,390);
line(607,392,607,398);
line(745,94,752,90);
line(752,90,751,96);
line(751,96,762,96);
line(762,96,751,100);
line(751,100,762,100);
line(762,100,746,104);
line(453,94,442,91);
line(442,91,452,96);
line(452,96,441,96);
line(441,96,449,100);
line(449,100,442,105);
line(442,105,453,103);























}
