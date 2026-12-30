#line 1 "C:/Users/azarg/OneDrive/Desktop/ssss/MyProject.c"









void stopOutputs(void);
void checkStop(void);
void setOutputs(unsigned char pins, unsigned char pumpEnable);
void myusDelay(unsigned int n);
void mymsDelay(unsigned int ms);
void nibbleOut(unsigned char n, unsigned char rs);
void lcdByte(unsigned char v, unsigned char rs);
void initLCD(void);
void display(unsigned char a, unsigned char b);
void cycleDelay(unsigned int ms);
void moveGate(unsigned char opening);
void startTimer1(void);
unsigned char readDistance(void);
unsigned char checkSensors(void);
void brew(void);

volatile unsigned char stopped, buzzerCount, buzzerDone;

unsigned char servoFault, cupSize, buttonsReady, bootFlags;
unsigned char startReleased, cancelRun, count;



const code char textLCD[][17] = {

 "SYSTEM STARTING ", "POWER ON        ",
 "READY           ", "CUP SIZE:       ",
 "CHECKING CUP    ", "PLEASE WAIT     ",
 "OPENING GATE    ", "PUMP ON         ",
 "CLOSING GATE    ", "WAIT TO STIR    ",
 "STIRRING...     ", "CYCLE COMPLETE  ",
 "IR: NO CUP      ", "LOW WATER       ",
 "NO ECHO         ", "RANGE: 2-100 CM ",
 "ECHO HIGH RA1   ", "START TO RETRY  ",
 "CYCLE FINISHED  ", "RELEASE BUTTONS ",
 "EMERGENCY STOP  ", "O STOP - SET I  ",
 "OTHER RESET     ", "CHECK 5V SUPPLY ",
 "CANCELED        ", "MOTORS OFF      ",
 "ADC TIMEOUT     ", "BROWNOUT RESET  ",
 "I RUN - RESET   ", "SERVO TIMING    ",
 "CHECK CCP2      "
};



void interrupt(void){



 if((INTCON & 0x02) != 0){

 stopped = 1;

 PORTC = 0x00;

 CCP1CON = 0x00;
 CCP2CON = 0x00;

 CCPR1L = 0;

 PORTC = 0x00;

 PORTE = 0x04;

 buzzerCount = 0;
 buzzerDone = 0;



 INTCON = INTCON & 0xC9;
 }



 else if((INTCON & 0x24) == 0x24){

 INTCON = INTCON & 0xFB;

 buzzerCount++;

 if(buzzerCount >= 183){

 PORTC = 0x00;

 INTCON = INTCON & 0xDF;

 buzzerCount = 0;

 buzzerDone = 1;
 }
 }
}

void main(void){

 unsigned char keys;

 INTCON = 0x00;

 bootFlags = PCON & 0x03;

 PCON = PCON | 0x03;

 buzzerCount = 0;
 buzzerDone = 0;

 servoFault = 0;
 stopped = 0;
 buttonsReady = 0;
 cupSize = 1;



 ADCON1 = 0x8E;
 ADCON0 = 0x81;



 PORTA = 0x00;
 PORTB = 0x00;
 PORTD = 0x00;
 PORTE = 0x00;

 stopOutputs();



 TRISA = 0x1B;
 TRISB = 0xFF;
 TRISC = 0x00;
 TRISD = 0x00;
 TRISE = 0x00;






 OPTION_REG = 0x45;



 PR2 = 99;

 T2CON = 0x05;



 INTCON = 0x00;

 INTCON = INTCON | 0x10;

 checkStop();



 INTCON = INTCON | 0x80;

 initLCD();

 checkStop();



 if(!stopped && (bootFlags & 0x02) &&
 !(bootFlags & 0x01)){

 PORTE = 0x04;

 display(27, 23);

 while(!stopped){

 stopOutputs();

 checkStop();
 }
 }



 if(!stopped){

 if(bootFlags & 0x02)

 display(0, 22);

 else

 display(0, 1);



 PORTE = 0x01;

 mymsDelay(200);



 PORTE = 0x02;

 mymsDelay(200);



 PORTE = 0x04;

 mymsDelay(200);

 mymsDelay(900);
 }

 if(!stopped){

 PORTE = 0x01;

 display(2, 3);
 }



 while(!stopped){

 if(PORTB & 0x01){

 stopped = 1;

 break;
 }

 keys = PORTB & 0x06;





 mymsDelay(25);

 if(stopped || keys != (PORTB & 0x06))

 continue;

 if(keys == 6){

 buttonsReady = 1;

 continue;
 }

 if(!buttonsReady)

 continue;

 buttonsReady = 0;



 if(keys == 2){

 cupSize++;

 if(cupSize > 3)

 cupSize = 1;

 PORTE = 0x01;

 display(2, 3);
 }



 else if(keys == 4)

 brew();

 else

 display(19, 3);
 }



 INTCON = 0x00;

 stopOutputs();

 PORTA = 0x00;

 PORTE = 0x04;

 keys = 0xFF;



 while(1){

 stopOutputs();

 if(PORTB & 0x01){

 if(keys != 1)

 display(20, 21);

 keys = 1;
 }

 else{

 if(keys != 0){

 if(servoFault)

 display(29, 30);

 else

 display(20, 28);
 }

 keys = 0;
 }

 myusDelay(20000u);
 }
}



void stopOutputs(void){

 PORTC = 0x00;

 CCP1CON = 0x00;

 CCP2CON = 0x00;

 CCPR1L = 0;

 PORTC = 0x00;
}



void checkStop(void){

 if((PORTB & 0x01) || (INTCON & 0x02)){

 stopped = 1;

 stopOutputs();

 PORTE = 0x04;
 }
}



void setOutputs(unsigned char pins,
 unsigned char pumpEnable){

 INTCON = INTCON & 0x7F;

 if(!stopped && !(PORTB & 0x01) &&
 !(INTCON & 0x02)){

 PORTC = pins;

 if(pumpEnable){

 CCPR1L = 100;

 CCP1CON = 0x0C;
 }
 }

 else{

 stopped = 1;

 PORTC = 0x00;

 CCP1CON = 0x00;

 CCP2CON = 0x00;
 }

 INTCON = INTCON | 0x80;
}






void myusDelay(unsigned int n){

 unsigned int p;

 p = 65535u - n + 1u;

 T1CON = 0x10;

 TMR1H = p / 256u;

 TMR1L = p & 0xFF;

 PIR1 = PIR1 & 0xFE;

 T1CON = 0x11;

 while(!(PIR1 & 0x01)){
 }

 T1CON = 0x10;
}



void mymsDelay(unsigned int ms){

 while(ms >= 5 && !stopped){

 checkStop();

 if(stopped)

 return;

 myusDelay(5000);

 ms -= 5;
 }

 if(ms && !stopped)

 myusDelay(ms * 1000u);
}






void nibbleOut(unsigned char n,
 unsigned char rs){

 unsigned char d;

 d = ((n & 0x0F) * 16) | rs;

 PORTD = d;

 myusDelay(1);

 PORTD = d | 0x08;

 myusDelay(2);

 PORTD = d;

 myusDelay(50);
}

void lcdByte(unsigned char v,
 unsigned char rs){

 nibbleOut(v / 16, rs);

 nibbleOut(v & 0x0F, rs);
}

void initLCD(void){

 myusDelay(50000u);

 nibbleOut(3, 0);

 myusDelay(5000);

 nibbleOut(3, 0);

 myusDelay(160);

 nibbleOut(3, 0);

 nibbleOut(2, 0);

 lcdByte(0x28, 0);

 lcdByte(0x0C, 0);

 lcdByte(6, 0);

 lcdByte(1, 0);

 myusDelay(2000);
}

void display(unsigned char a,
 unsigned char b){

 unsigned char k;

 if(stopped && a != 20 && a != 29){

 a = 20;

 b = 21;
 }

 lcdByte(0x80, 0);

 for(k = 0; k < 16; k++)

 lcdByte(textLCD[a][k], 4);

 lcdByte(0xC0, 0);

 for(k = 0; k < 16; k++)

 lcdByte(textLCD[b][k], 4);

 if(b == 3){

 lcdByte(0xCA, 0);

 lcdByte('0' + cupSize, 4);
 }
}



void cycleDelay(unsigned int ms){

 while(ms >= 5 && !stopped && !cancelRun){

 checkStop();

 if(stopped)

 return;

 myusDelay(5000);

 ms -= 5;

 if(PORTB & 0x02){

 if(!startReleased){

 count++;

 if(count >= 4){

 startReleased = 1;

 count = 0;
 }
 }

 else

 count = 0;
 }

 else if(startReleased){

 count++;

 if(count >= 3)

 cancelRun = 1;
 }

 else

 count = 0;
 }
}




void moveGate(unsigned char opening){

 unsigned char k;

 stopOutputs();

 for(k = 0; k < 25 && !stopped; k++){

 T1CON = 0x10;

 TMR1H = 0;

 TMR1L = 0;



 CCPR2H = 0x01;

 CCPR2L = 0xF4;

 PIR2 = PIR2 & 0xFE;

 INTCON = INTCON & 0x7F;

 if(!stopped && !(PORTB & 0x01) &&
 !(INTCON & 0x02)){

 CCP2CON = 0x08;

 T1CON = 0x11;
 }

 else

 stopped = 1;

 INTCON = INTCON | 0x80;

 while(!(PIR2 & 0x01) && !stopped){

 if(TMR1H >= 4){

 servoFault = 1;

 stopped = 1;
 }
 }

 if(stopped){

 stopOutputs();

 return;
 }

 if(opening){



 CCPR2H = 0x09;

 CCPR2L = 0xC4;
 }

 else{



 CCPR2H = 0x05;

 CCPR2L = 0xDC;
 }

 PIR2 = PIR2 & 0xFE;

 INTCON = INTCON & 0x7F;

 if(!stopped && !(PORTB & 0x01) &&
 !(INTCON & 0x02))

 CCP2CON = 0x09;

 else

 stopped = 1;

 INTCON = INTCON | 0x80;

 while(!(PIR2 & 0x01) && !stopped){

 if(TMR1H >= 12){

 servoFault = 1;

 stopped = 1;
 }
 }

 CCP2CON = 0x00;

 PORTC = 0x00;

 T1CON = 0x10;

 if(stopped)

 return;

 if(opening){

 cycleDelay(15);

 if(cancelRun || stopped)

 return;

 myusDelay(2500);
 }

 else

 myusDelay(18500u);
 }
}



void startTimer1(void){

 T1CON = 0x10;

 TMR1H = 0;

 TMR1L = 0;

 T1CON = 0x11;
}





unsigned char readDistance(void){

 unsigned int widthUs;

 if(PORTA & 0x02)

 return 16;

 PORTA = 0x00;

 myusDelay(2);

 PORTA = 0x04;

 myusDelay(10);

 PORTA = 0x00;

 startTimer1();

 while(!(PORTA & 0x02)){

 if(stopped || TMR1H >= 100){

 T1CON = 0x10;

 return 14;
 }
 }

 startTimer1();

 while(PORTA & 0x02){

 if(stopped || TMR1H >= 100){

 T1CON = 0x10;

 return 16;
 }
 }

 T1CON = 0x10;

 widthUs = (unsigned int)TMR1H * 256u + TMR1L;

 if(widthUs < 116 || widthUs > 5800)

 return 15;

 return 0;
}



unsigned char checkSensors(void){

 unsigned int level;

 unsigned char n, result;



 if(stopped || (PORTA & 0x08))

 return 12;



 PORTA = 0x20;

 mymsDelay(20);



 ADCON0 = ADCON0 | 0x04;

 for(n = 0; n < 100; n++){

 if(!(ADCON0 & 0x04) || stopped)

 break;

 myusDelay(5);
 }

 PORTA = 0x00;

 if(stopped || (ADCON0 & 0x04)){

 ADCON0 = 0x81;

 return 26;
 }

 level = (unsigned int)ADRESH * 256u + ADRESL;

 if(level < 300)

 return 13;



 result = readDistance();

 if(!stopped &&
 (result == 14 || result == 16)){

 mymsDelay(80);

 if(!stopped)

 result = readDistance();
 }

 if(PORTA & 0x08)

 return 12;

 return result;
}



void brew(void){

 unsigned char err;

 stopOutputs();

 PORTE = 0x02;

 display(4, 5);

 err = checkSensors();

 if(stopped)

 return;

 if(err){

 PORTE = 0x04;

 display(err, 17);

 return;
 }

 startReleased = 0;

 count = 0;

 cancelRun = 0;



 display(6, 3);

 moveGate(1);

 cycleDelay(200);



 if(!stopped && !cancelRun){

 display(7, 3);

 setOutputs(0x01, 0);

 mymsDelay(2);

 setOutputs(0x01, 1);





 cycleDelay((unsigned int)cupSize * 2000u);

 stopOutputs();

 cycleDelay(200);
 }

 if(stopped)

 return;



 display(8, 3);

 moveGate(0);

 if(!stopped && !cancelRun){

 display(9, 3);

 cycleDelay(1500);
 }



 if(!stopped && !cancelRun){

 display(10, 3);

 setOutputs(0x10, 0);

 mymsDelay(2);

 setOutputs(0x50, 0);

 cycleDelay(3000);

 stopOutputs();

 cycleDelay(300);
 }

 stopOutputs();

 if(stopped)

 return;

 if(cancelRun){

 PORTE = 0x04;

 display(24, 25);

 return;
 }



 err = checkSensors();

 if(stopped)

 return;

 if(err){

 PORTE = 0x04;

 display(18, err);

 return;
 }



 PORTE = 0x01;

 display(11, 3);






 INTCON = INTCON & 0x7F;

 if(!stopped && !(PORTB & 0x01) &&
 !(INTCON & 0x02)){

 buzzerCount = 0;

 buzzerDone = 0;

 PORTC = 0x80;

 TMR0 = 0;

 INTCON = INTCON & 0xFB;

 INTCON = INTCON | 0x20;
 }

 else{

 stopped = 1;

 PORTC = 0x00;
 }

 INTCON = INTCON | 0x80;



 while((INTCON & 0x20) && !stopped){

 checkStop();
 }

 INTCON = INTCON & 0xDB;

 stopOutputs();



 if(buzzerDone && !stopped){

 buzzerDone = 0;

 checkStop();

 if(!stopped)

 display(2, 3);
 }
}
