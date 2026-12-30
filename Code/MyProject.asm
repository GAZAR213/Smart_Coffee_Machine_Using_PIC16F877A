
_interrupt:
	MOVWF      R15+0
	SWAPF      STATUS+0, 0
	CLRF       STATUS+0
	MOVWF      ___saveSTATUS+0
	MOVF       PCLATH+0, 0
	MOVWF      ___savePCLATH+0
	CLRF       PCLATH+0

;MyProject.c,55 :: 		void interrupt(void){
;MyProject.c,59 :: 		if((INTCON & 0x02) != 0){
	MOVLW      2
	ANDWF      INTCON+0, 0
	MOVWF      R1+0
	MOVF       R1+0, 0
	XORLW      0
	BTFSC      STATUS+0, 2
	GOTO       L_interrupt0
;MyProject.c,61 :: 		stopped = 1;
	MOVLW      1
	MOVWF      _stopped+0
;MyProject.c,63 :: 		PORTC = 0x00;
	CLRF       PORTC+0
;MyProject.c,65 :: 		CCP1CON = 0x00;
	CLRF       CCP1CON+0
;MyProject.c,66 :: 		CCP2CON = 0x00;
	CLRF       CCP2CON+0
;MyProject.c,68 :: 		CCPR1L = 0;
	CLRF       CCPR1L+0
;MyProject.c,70 :: 		PORTC = 0x00;
	CLRF       PORTC+0
;MyProject.c,72 :: 		PORTE = 0x04;
	MOVLW      4
	MOVWF      PORTE+0
;MyProject.c,74 :: 		buzzerCount = 0;
	CLRF       _buzzerCount+0
;MyProject.c,75 :: 		buzzerDone = 0;
	CLRF       _buzzerDone+0
;MyProject.c,79 :: 		INTCON = INTCON & 0xC9;
	MOVLW      201
	ANDWF      INTCON+0, 1
;MyProject.c,80 :: 		}
	GOTO       L_interrupt1
L_interrupt0:
;MyProject.c,84 :: 		else if((INTCON & 0x24) == 0x24){
	MOVLW      36
	ANDWF      INTCON+0, 0
	MOVWF      R1+0
	MOVF       R1+0, 0
	XORLW      36
	BTFSS      STATUS+0, 2
	GOTO       L_interrupt2
;MyProject.c,86 :: 		INTCON = INTCON & 0xFB; // Clear T0IF
	MOVLW      251
	ANDWF      INTCON+0, 1
;MyProject.c,88 :: 		buzzerCount++;
	INCF       _buzzerCount+0, 0
	MOVWF      R0+0
	MOVF       R0+0, 0
	MOVWF      _buzzerCount+0
;MyProject.c,90 :: 		if(buzzerCount >= 183){
	MOVLW      183
	SUBWF      _buzzerCount+0, 0
	BTFSS      STATUS+0, 0
	GOTO       L_interrupt3
;MyProject.c,92 :: 		PORTC = 0x00; // Buzzer OFF
	CLRF       PORTC+0
;MyProject.c,94 :: 		INTCON = INTCON & 0xDF;
	MOVLW      223
	ANDWF      INTCON+0, 1
;MyProject.c,96 :: 		buzzerCount = 0;
	CLRF       _buzzerCount+0
;MyProject.c,98 :: 		buzzerDone = 1;
	MOVLW      1
	MOVWF      _buzzerDone+0
;MyProject.c,99 :: 		}
L_interrupt3:
;MyProject.c,100 :: 		}
L_interrupt2:
L_interrupt1:
;MyProject.c,101 :: 		}
L_end_interrupt:
L__interrupt198:
	MOVF       ___savePCLATH+0, 0
	MOVWF      PCLATH+0
	SWAPF      ___saveSTATUS+0, 0
	MOVWF      STATUS+0
	SWAPF      R15+0, 1
	SWAPF      R15+0, 0
	RETFIE
; end of _interrupt

_main:

;MyProject.c,103 :: 		void main(void){
;MyProject.c,107 :: 		INTCON = 0x00;
	CLRF       INTCON+0
;MyProject.c,109 :: 		bootFlags = PCON & 0x03;
	MOVLW      3
	ANDWF      PCON+0, 0
	MOVWF      _bootFlags+0
;MyProject.c,111 :: 		PCON = PCON | 0x03;
	MOVLW      3
	IORWF      PCON+0, 1
;MyProject.c,113 :: 		buzzerCount = 0;
	CLRF       _buzzerCount+0
;MyProject.c,114 :: 		buzzerDone = 0;
	CLRF       _buzzerDone+0
;MyProject.c,116 :: 		servoFault = 0;
	CLRF       _servoFault+0
;MyProject.c,117 :: 		stopped = 0;
	CLRF       _stopped+0
;MyProject.c,118 :: 		buttonsReady = 0;
	CLRF       _buttonsReady+0
;MyProject.c,119 :: 		cupSize = 1;
	MOVLW      1
	MOVWF      _cupSize+0
;MyProject.c,123 :: 		ADCON1 = 0x8E;
	MOVLW      142
	MOVWF      ADCON1+0
;MyProject.c,124 :: 		ADCON0 = 0x81;
	MOVLW      129
	MOVWF      ADCON0+0
;MyProject.c,128 :: 		PORTA = 0x00;
	CLRF       PORTA+0
;MyProject.c,129 :: 		PORTB = 0x00;
	CLRF       PORTB+0
;MyProject.c,130 :: 		PORTD = 0x00;
	CLRF       PORTD+0
;MyProject.c,131 :: 		PORTE = 0x00;
	CLRF       PORTE+0
;MyProject.c,133 :: 		stopOutputs();
	CALL       _stopOutputs+0
;MyProject.c,137 :: 		TRISA = 0x1B;
	MOVLW      27
	MOVWF      TRISA+0
;MyProject.c,138 :: 		TRISB = 0xFF;
	MOVLW      255
	MOVWF      TRISB+0
;MyProject.c,139 :: 		TRISC = 0x00;
	CLRF       TRISC+0
;MyProject.c,140 :: 		TRISD = 0x00;
	CLRF       TRISD+0
;MyProject.c,141 :: 		TRISE = 0x00;
	CLRF       TRISE+0
;MyProject.c,148 :: 		OPTION_REG = 0x45;
	MOVLW      69
	MOVWF      OPTION_REG+0
;MyProject.c,152 :: 		PR2 = 99;
	MOVLW      99
	MOVWF      PR2+0
;MyProject.c,154 :: 		T2CON = 0x05;
	MOVLW      5
	MOVWF      T2CON+0
;MyProject.c,158 :: 		INTCON = 0x00;
	CLRF       INTCON+0
;MyProject.c,160 :: 		INTCON = INTCON | 0x10;
	BSF        INTCON+0, 4
;MyProject.c,162 :: 		checkStop();
	CALL       _checkStop+0
;MyProject.c,166 :: 		INTCON = INTCON | 0x80;
	BSF        INTCON+0, 7
;MyProject.c,168 :: 		initLCD();
	CALL       _initLCD+0
;MyProject.c,170 :: 		checkStop();
	CALL       _checkStop+0
;MyProject.c,174 :: 		if(!stopped && (bootFlags & 0x02) &&
	MOVF       _stopped+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_main6
	BTFSS      _bootFlags+0, 1
	GOTO       L_main6
;MyProject.c,175 :: 		!(bootFlags & 0x01)){
	BTFSC      _bootFlags+0, 0
	GOTO       L_main6
L__main170:
;MyProject.c,177 :: 		PORTE = 0x04;
	MOVLW      4
	MOVWF      PORTE+0
;MyProject.c,179 :: 		display(27, 23);
	MOVLW      27
	MOVWF      FARG_display_a+0
	MOVLW      23
	MOVWF      FARG_display_b+0
	CALL       _display+0
;MyProject.c,181 :: 		while(!stopped){
L_main7:
	MOVF       _stopped+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_main8
;MyProject.c,183 :: 		stopOutputs();
	CALL       _stopOutputs+0
;MyProject.c,185 :: 		checkStop();
	CALL       _checkStop+0
;MyProject.c,186 :: 		}
	GOTO       L_main7
L_main8:
;MyProject.c,187 :: 		}
L_main6:
;MyProject.c,191 :: 		if(!stopped){
	MOVF       _stopped+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_main9
;MyProject.c,193 :: 		if(bootFlags & 0x02)
	BTFSS      _bootFlags+0, 1
	GOTO       L_main10
;MyProject.c,195 :: 		display(0, 22);
	CLRF       FARG_display_a+0
	MOVLW      22
	MOVWF      FARG_display_b+0
	CALL       _display+0
	GOTO       L_main11
L_main10:
;MyProject.c,199 :: 		display(0, 1);
	CLRF       FARG_display_a+0
	MOVLW      1
	MOVWF      FARG_display_b+0
	CALL       _display+0
L_main11:
;MyProject.c,203 :: 		PORTE = 0x01;
	MOVLW      1
	MOVWF      PORTE+0
;MyProject.c,205 :: 		mymsDelay(200);
	MOVLW      200
	MOVWF      FARG_mymsDelay_ms+0
	CLRF       FARG_mymsDelay_ms+1
	CALL       _mymsDelay+0
;MyProject.c,209 :: 		PORTE = 0x02;
	MOVLW      2
	MOVWF      PORTE+0
;MyProject.c,211 :: 		mymsDelay(200);
	MOVLW      200
	MOVWF      FARG_mymsDelay_ms+0
	CLRF       FARG_mymsDelay_ms+1
	CALL       _mymsDelay+0
;MyProject.c,215 :: 		PORTE = 0x04;
	MOVLW      4
	MOVWF      PORTE+0
;MyProject.c,217 :: 		mymsDelay(200);
	MOVLW      200
	MOVWF      FARG_mymsDelay_ms+0
	CLRF       FARG_mymsDelay_ms+1
	CALL       _mymsDelay+0
;MyProject.c,219 :: 		mymsDelay(900);
	MOVLW      132
	MOVWF      FARG_mymsDelay_ms+0
	MOVLW      3
	MOVWF      FARG_mymsDelay_ms+1
	CALL       _mymsDelay+0
;MyProject.c,220 :: 		}
L_main9:
;MyProject.c,222 :: 		if(!stopped){
	MOVF       _stopped+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_main12
;MyProject.c,224 :: 		PORTE = 0x01;
	MOVLW      1
	MOVWF      PORTE+0
;MyProject.c,226 :: 		display(2, 3);
	MOVLW      2
	MOVWF      FARG_display_a+0
	MOVLW      3
	MOVWF      FARG_display_b+0
	CALL       _display+0
;MyProject.c,227 :: 		}
L_main12:
;MyProject.c,231 :: 		while(!stopped){
L_main13:
	MOVF       _stopped+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_main14
;MyProject.c,233 :: 		if(PORTB & 0x01){
	BTFSS      PORTB+0, 0
	GOTO       L_main15
;MyProject.c,235 :: 		stopped = 1;
	MOVLW      1
	MOVWF      _stopped+0
;MyProject.c,237 :: 		break;
	GOTO       L_main14
;MyProject.c,238 :: 		}
L_main15:
;MyProject.c,240 :: 		keys = PORTB & 0x06;
	MOVLW      6
	ANDWF      PORTB+0, 0
	MOVWF      main_keys_L0+0
;MyProject.c,246 :: 		mymsDelay(25);
	MOVLW      25
	MOVWF      FARG_mymsDelay_ms+0
	MOVLW      0
	MOVWF      FARG_mymsDelay_ms+1
	CALL       _mymsDelay+0
;MyProject.c,248 :: 		if(stopped || keys != (PORTB & 0x06))
	MOVF       _stopped+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main169
	MOVLW      6
	ANDWF      PORTB+0, 0
	MOVWF      R1+0
	MOVF       main_keys_L0+0, 0
	XORWF      R1+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main169
	GOTO       L_main18
L__main169:
;MyProject.c,250 :: 		continue;
	GOTO       L_main13
L_main18:
;MyProject.c,252 :: 		if(keys == 6){
	MOVF       main_keys_L0+0, 0
	XORLW      6
	BTFSS      STATUS+0, 2
	GOTO       L_main19
;MyProject.c,254 :: 		buttonsReady = 1;
	MOVLW      1
	MOVWF      _buttonsReady+0
;MyProject.c,256 :: 		continue;
	GOTO       L_main13
;MyProject.c,257 :: 		}
L_main19:
;MyProject.c,259 :: 		if(!buttonsReady)
	MOVF       _buttonsReady+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_main20
;MyProject.c,261 :: 		continue;
	GOTO       L_main13
L_main20:
;MyProject.c,263 :: 		buttonsReady = 0;
	CLRF       _buttonsReady+0
;MyProject.c,267 :: 		if(keys == 2){
	MOVF       main_keys_L0+0, 0
	XORLW      2
	BTFSS      STATUS+0, 2
	GOTO       L_main21
;MyProject.c,269 :: 		cupSize++;
	INCF       _cupSize+0, 1
;MyProject.c,271 :: 		if(cupSize > 3)
	MOVF       _cupSize+0, 0
	SUBLW      3
	BTFSC      STATUS+0, 0
	GOTO       L_main22
;MyProject.c,273 :: 		cupSize = 1;
	MOVLW      1
	MOVWF      _cupSize+0
L_main22:
;MyProject.c,275 :: 		PORTE = 0x01;
	MOVLW      1
	MOVWF      PORTE+0
;MyProject.c,277 :: 		display(2, 3);
	MOVLW      2
	MOVWF      FARG_display_a+0
	MOVLW      3
	MOVWF      FARG_display_b+0
	CALL       _display+0
;MyProject.c,278 :: 		}
	GOTO       L_main23
L_main21:
;MyProject.c,282 :: 		else if(keys == 4)
	MOVF       main_keys_L0+0, 0
	XORLW      4
	BTFSS      STATUS+0, 2
	GOTO       L_main24
;MyProject.c,284 :: 		brew();
	CALL       _brew+0
	GOTO       L_main25
L_main24:
;MyProject.c,288 :: 		display(19, 3);
	MOVLW      19
	MOVWF      FARG_display_a+0
	MOVLW      3
	MOVWF      FARG_display_b+0
	CALL       _display+0
L_main25:
L_main23:
;MyProject.c,289 :: 		}
	GOTO       L_main13
L_main14:
;MyProject.c,293 :: 		INTCON = 0x00;
	CLRF       INTCON+0
;MyProject.c,295 :: 		stopOutputs();
	CALL       _stopOutputs+0
;MyProject.c,297 :: 		PORTA = 0x00;
	CLRF       PORTA+0
;MyProject.c,299 :: 		PORTE = 0x04;
	MOVLW      4
	MOVWF      PORTE+0
;MyProject.c,301 :: 		keys = 0xFF;
	MOVLW      255
	MOVWF      main_keys_L0+0
;MyProject.c,305 :: 		while(1){
L_main26:
;MyProject.c,307 :: 		stopOutputs();
	CALL       _stopOutputs+0
;MyProject.c,309 :: 		if(PORTB & 0x01){
	BTFSS      PORTB+0, 0
	GOTO       L_main28
;MyProject.c,311 :: 		if(keys != 1)
	MOVF       main_keys_L0+0, 0
	XORLW      1
	BTFSC      STATUS+0, 2
	GOTO       L_main29
;MyProject.c,313 :: 		display(20, 21);
	MOVLW      20
	MOVWF      FARG_display_a+0
	MOVLW      21
	MOVWF      FARG_display_b+0
	CALL       _display+0
L_main29:
;MyProject.c,315 :: 		keys = 1;
	MOVLW      1
	MOVWF      main_keys_L0+0
;MyProject.c,316 :: 		}
	GOTO       L_main30
L_main28:
;MyProject.c,320 :: 		if(keys != 0){
	MOVF       main_keys_L0+0, 0
	XORLW      0
	BTFSC      STATUS+0, 2
	GOTO       L_main31
;MyProject.c,322 :: 		if(servoFault)
	MOVF       _servoFault+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_main32
;MyProject.c,324 :: 		display(29, 30);
	MOVLW      29
	MOVWF      FARG_display_a+0
	MOVLW      30
	MOVWF      FARG_display_b+0
	CALL       _display+0
	GOTO       L_main33
L_main32:
;MyProject.c,328 :: 		display(20, 28);
	MOVLW      20
	MOVWF      FARG_display_a+0
	MOVLW      28
	MOVWF      FARG_display_b+0
	CALL       _display+0
L_main33:
;MyProject.c,329 :: 		}
L_main31:
;MyProject.c,331 :: 		keys = 0;
	CLRF       main_keys_L0+0
;MyProject.c,332 :: 		}
L_main30:
;MyProject.c,334 :: 		myusDelay(20000u);
	MOVLW      32
	MOVWF      FARG_myusDelay_n+0
	MOVLW      78
	MOVWF      FARG_myusDelay_n+1
	CALL       _myusDelay+0
;MyProject.c,335 :: 		}
	GOTO       L_main26
;MyProject.c,336 :: 		}
L_end_main:
	GOTO       $+0
; end of _main

_stopOutputs:

;MyProject.c,340 :: 		void stopOutputs(void){
;MyProject.c,342 :: 		PORTC = 0x00;
	CLRF       PORTC+0
;MyProject.c,344 :: 		CCP1CON = 0x00;
	CLRF       CCP1CON+0
;MyProject.c,346 :: 		CCP2CON = 0x00;
	CLRF       CCP2CON+0
;MyProject.c,348 :: 		CCPR1L = 0;
	CLRF       CCPR1L+0
;MyProject.c,350 :: 		PORTC = 0x00;
	CLRF       PORTC+0
;MyProject.c,351 :: 		}
L_end_stopOutputs:
	RETURN
; end of _stopOutputs

_checkStop:

;MyProject.c,355 :: 		void checkStop(void){
;MyProject.c,357 :: 		if((PORTB & 0x01) || (INTCON & 0x02)){
	BTFSC      PORTB+0, 0
	GOTO       L__checkStop171
	BTFSC      INTCON+0, 1
	GOTO       L__checkStop171
	GOTO       L_checkStop36
L__checkStop171:
;MyProject.c,359 :: 		stopped = 1;
	MOVLW      1
	MOVWF      _stopped+0
;MyProject.c,361 :: 		stopOutputs();
	CALL       _stopOutputs+0
;MyProject.c,363 :: 		PORTE = 0x04;
	MOVLW      4
	MOVWF      PORTE+0
;MyProject.c,364 :: 		}
L_checkStop36:
;MyProject.c,365 :: 		}
L_end_checkStop:
	RETURN
; end of _checkStop

_setOutputs:

;MyProject.c,370 :: 		unsigned char pumpEnable){
;MyProject.c,372 :: 		INTCON = INTCON & 0x7F;
	MOVLW      127
	ANDWF      INTCON+0, 1
;MyProject.c,374 :: 		if(!stopped && !(PORTB & 0x01) &&
	MOVF       _stopped+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_setOutputs39
	BTFSC      PORTB+0, 0
	GOTO       L_setOutputs39
;MyProject.c,375 :: 		!(INTCON & 0x02)){
	BTFSC      INTCON+0, 1
	GOTO       L_setOutputs39
L__setOutputs172:
;MyProject.c,377 :: 		PORTC = pins;
	MOVF       FARG_setOutputs_pins+0, 0
	MOVWF      PORTC+0
;MyProject.c,379 :: 		if(pumpEnable){
	MOVF       FARG_setOutputs_pumpEnable+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_setOutputs40
;MyProject.c,381 :: 		CCPR1L = 100;
	MOVLW      100
	MOVWF      CCPR1L+0
;MyProject.c,383 :: 		CCP1CON = 0x0C;
	MOVLW      12
	MOVWF      CCP1CON+0
;MyProject.c,384 :: 		}
L_setOutputs40:
;MyProject.c,385 :: 		}
	GOTO       L_setOutputs41
L_setOutputs39:
;MyProject.c,389 :: 		stopped = 1;
	MOVLW      1
	MOVWF      _stopped+0
;MyProject.c,391 :: 		PORTC = 0x00;
	CLRF       PORTC+0
;MyProject.c,393 :: 		CCP1CON = 0x00;
	CLRF       CCP1CON+0
;MyProject.c,395 :: 		CCP2CON = 0x00;
	CLRF       CCP2CON+0
;MyProject.c,396 :: 		}
L_setOutputs41:
;MyProject.c,398 :: 		INTCON = INTCON | 0x80;
	BSF        INTCON+0, 7
;MyProject.c,399 :: 		}
L_end_setOutputs:
	RETURN
; end of _setOutputs

_myusDelay:

;MyProject.c,406 :: 		void myusDelay(unsigned int n){
;MyProject.c,410 :: 		p = 65535u - n + 1u;
	MOVF       FARG_myusDelay_n+0, 0
	SUBLW      255
	MOVWF      R0+0
	MOVF       FARG_myusDelay_n+1, 0
	BTFSS      STATUS+0, 0
	ADDLW      1
	SUBLW      255
	MOVWF      R0+1
	MOVF       R0+0, 0
	ADDLW      1
	MOVWF      R3+0
	MOVLW      0
	BTFSC      STATUS+0, 0
	ADDLW      1
	ADDWF      R0+1, 0
	MOVWF      R3+1
;MyProject.c,412 :: 		T1CON = 0x10;
	MOVLW      16
	MOVWF      T1CON+0
;MyProject.c,414 :: 		TMR1H = p / 256u;
	MOVF       R3+1, 0
	MOVWF      R0+0
	CLRF       R0+1
	MOVF       R0+0, 0
	MOVWF      TMR1H+0
;MyProject.c,416 :: 		TMR1L = p & 0xFF;
	MOVLW      255
	ANDWF      R3+0, 0
	MOVWF      TMR1L+0
;MyProject.c,418 :: 		PIR1 = PIR1 & 0xFE;
	MOVLW      254
	ANDWF      PIR1+0, 1
;MyProject.c,420 :: 		T1CON = 0x11;
	MOVLW      17
	MOVWF      T1CON+0
;MyProject.c,422 :: 		while(!(PIR1 & 0x01)){
L_myusDelay42:
	BTFSC      PIR1+0, 0
	GOTO       L_myusDelay43
;MyProject.c,423 :: 		}
	GOTO       L_myusDelay42
L_myusDelay43:
;MyProject.c,425 :: 		T1CON = 0x10;
	MOVLW      16
	MOVWF      T1CON+0
;MyProject.c,426 :: 		}
L_end_myusDelay:
	RETURN
; end of _myusDelay

_mymsDelay:

;MyProject.c,430 :: 		void mymsDelay(unsigned int ms){
;MyProject.c,432 :: 		while(ms >= 5 && !stopped){
L_mymsDelay44:
	MOVLW      0
	SUBWF      FARG_mymsDelay_ms+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__mymsDelay205
	MOVLW      5
	SUBWF      FARG_mymsDelay_ms+0, 0
L__mymsDelay205:
	BTFSS      STATUS+0, 0
	GOTO       L_mymsDelay45
	MOVF       _stopped+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_mymsDelay45
L__mymsDelay174:
;MyProject.c,434 :: 		checkStop();
	CALL       _checkStop+0
;MyProject.c,436 :: 		if(stopped)
	MOVF       _stopped+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_mymsDelay48
;MyProject.c,438 :: 		return;
	GOTO       L_end_mymsDelay
L_mymsDelay48:
;MyProject.c,440 :: 		myusDelay(5000);
	MOVLW      136
	MOVWF      FARG_myusDelay_n+0
	MOVLW      19
	MOVWF      FARG_myusDelay_n+1
	CALL       _myusDelay+0
;MyProject.c,442 :: 		ms -= 5;
	MOVLW      5
	SUBWF      FARG_mymsDelay_ms+0, 1
	BTFSS      STATUS+0, 0
	DECF       FARG_mymsDelay_ms+1, 1
;MyProject.c,443 :: 		}
	GOTO       L_mymsDelay44
L_mymsDelay45:
;MyProject.c,445 :: 		if(ms && !stopped)
	MOVF       FARG_mymsDelay_ms+0, 0
	IORWF      FARG_mymsDelay_ms+1, 0
	BTFSC      STATUS+0, 2
	GOTO       L_mymsDelay51
	MOVF       _stopped+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_mymsDelay51
L__mymsDelay173:
;MyProject.c,447 :: 		myusDelay(ms * 1000u);
	MOVF       FARG_mymsDelay_ms+0, 0
	MOVWF      R0+0
	MOVF       FARG_mymsDelay_ms+1, 0
	MOVWF      R0+1
	MOVLW      232
	MOVWF      R4+0
	MOVLW      3
	MOVWF      R4+1
	CALL       _Mul_16X16_U+0
	MOVF       R0+0, 0
	MOVWF      FARG_myusDelay_n+0
	MOVF       R0+1, 0
	MOVWF      FARG_myusDelay_n+1
	CALL       _myusDelay+0
L_mymsDelay51:
;MyProject.c,448 :: 		}
L_end_mymsDelay:
	RETURN
; end of _mymsDelay

_nibbleOut:

;MyProject.c,456 :: 		unsigned char rs){
;MyProject.c,460 :: 		d = ((n & 0x0F) * 16) | rs;
	MOVLW      15
	ANDWF      FARG_nibbleOut_n+0, 0
	MOVWF      R2+0
	MOVF       R2+0, 0
	MOVWF      R0+0
	RLF        R0+0, 1
	BCF        R0+0, 0
	RLF        R0+0, 1
	BCF        R0+0, 0
	RLF        R0+0, 1
	BCF        R0+0, 0
	RLF        R0+0, 1
	BCF        R0+0, 0
	MOVF       FARG_nibbleOut_rs+0, 0
	IORWF      R0+0, 1
	MOVF       R0+0, 0
	MOVWF      nibbleOut_d_L0+0
;MyProject.c,462 :: 		PORTD = d;
	MOVF       R0+0, 0
	MOVWF      PORTD+0
;MyProject.c,464 :: 		myusDelay(1);
	MOVLW      1
	MOVWF      FARG_myusDelay_n+0
	MOVLW      0
	MOVWF      FARG_myusDelay_n+1
	CALL       _myusDelay+0
;MyProject.c,466 :: 		PORTD = d | 0x08;
	MOVLW      8
	IORWF      nibbleOut_d_L0+0, 0
	MOVWF      PORTD+0
;MyProject.c,468 :: 		myusDelay(2);
	MOVLW      2
	MOVWF      FARG_myusDelay_n+0
	MOVLW      0
	MOVWF      FARG_myusDelay_n+1
	CALL       _myusDelay+0
;MyProject.c,470 :: 		PORTD = d;
	MOVF       nibbleOut_d_L0+0, 0
	MOVWF      PORTD+0
;MyProject.c,472 :: 		myusDelay(50);
	MOVLW      50
	MOVWF      FARG_myusDelay_n+0
	MOVLW      0
	MOVWF      FARG_myusDelay_n+1
	CALL       _myusDelay+0
;MyProject.c,473 :: 		}
L_end_nibbleOut:
	RETURN
; end of _nibbleOut

_lcdByte:

;MyProject.c,476 :: 		unsigned char rs){
;MyProject.c,478 :: 		nibbleOut(v / 16, rs);
	MOVF       FARG_lcdByte_v+0, 0
	MOVWF      FARG_nibbleOut_n+0
	RRF        FARG_nibbleOut_n+0, 1
	BCF        FARG_nibbleOut_n+0, 7
	RRF        FARG_nibbleOut_n+0, 1
	BCF        FARG_nibbleOut_n+0, 7
	RRF        FARG_nibbleOut_n+0, 1
	BCF        FARG_nibbleOut_n+0, 7
	RRF        FARG_nibbleOut_n+0, 1
	BCF        FARG_nibbleOut_n+0, 7
	MOVF       FARG_lcdByte_rs+0, 0
	MOVWF      FARG_nibbleOut_rs+0
	CALL       _nibbleOut+0
;MyProject.c,480 :: 		nibbleOut(v & 0x0F, rs);
	MOVLW      15
	ANDWF      FARG_lcdByte_v+0, 0
	MOVWF      FARG_nibbleOut_n+0
	MOVF       FARG_lcdByte_rs+0, 0
	MOVWF      FARG_nibbleOut_rs+0
	CALL       _nibbleOut+0
;MyProject.c,481 :: 		}
L_end_lcdByte:
	RETURN
; end of _lcdByte

_initLCD:

;MyProject.c,483 :: 		void initLCD(void){
;MyProject.c,485 :: 		myusDelay(50000u);
	MOVLW      80
	MOVWF      FARG_myusDelay_n+0
	MOVLW      195
	MOVWF      FARG_myusDelay_n+1
	CALL       _myusDelay+0
;MyProject.c,487 :: 		nibbleOut(3, 0);
	MOVLW      3
	MOVWF      FARG_nibbleOut_n+0
	CLRF       FARG_nibbleOut_rs+0
	CALL       _nibbleOut+0
;MyProject.c,489 :: 		myusDelay(5000);
	MOVLW      136
	MOVWF      FARG_myusDelay_n+0
	MOVLW      19
	MOVWF      FARG_myusDelay_n+1
	CALL       _myusDelay+0
;MyProject.c,491 :: 		nibbleOut(3, 0);
	MOVLW      3
	MOVWF      FARG_nibbleOut_n+0
	CLRF       FARG_nibbleOut_rs+0
	CALL       _nibbleOut+0
;MyProject.c,493 :: 		myusDelay(160);
	MOVLW      160
	MOVWF      FARG_myusDelay_n+0
	CLRF       FARG_myusDelay_n+1
	CALL       _myusDelay+0
;MyProject.c,495 :: 		nibbleOut(3, 0);
	MOVLW      3
	MOVWF      FARG_nibbleOut_n+0
	CLRF       FARG_nibbleOut_rs+0
	CALL       _nibbleOut+0
;MyProject.c,497 :: 		nibbleOut(2, 0);
	MOVLW      2
	MOVWF      FARG_nibbleOut_n+0
	CLRF       FARG_nibbleOut_rs+0
	CALL       _nibbleOut+0
;MyProject.c,499 :: 		lcdByte(0x28, 0);
	MOVLW      40
	MOVWF      FARG_lcdByte_v+0
	CLRF       FARG_lcdByte_rs+0
	CALL       _lcdByte+0
;MyProject.c,501 :: 		lcdByte(0x0C, 0);
	MOVLW      12
	MOVWF      FARG_lcdByte_v+0
	CLRF       FARG_lcdByte_rs+0
	CALL       _lcdByte+0
;MyProject.c,503 :: 		lcdByte(6, 0);
	MOVLW      6
	MOVWF      FARG_lcdByte_v+0
	CLRF       FARG_lcdByte_rs+0
	CALL       _lcdByte+0
;MyProject.c,505 :: 		lcdByte(1, 0);
	MOVLW      1
	MOVWF      FARG_lcdByte_v+0
	CLRF       FARG_lcdByte_rs+0
	CALL       _lcdByte+0
;MyProject.c,507 :: 		myusDelay(2000);
	MOVLW      208
	MOVWF      FARG_myusDelay_n+0
	MOVLW      7
	MOVWF      FARG_myusDelay_n+1
	CALL       _myusDelay+0
;MyProject.c,508 :: 		}
L_end_initLCD:
	RETURN
; end of _initLCD

_display:

;MyProject.c,511 :: 		unsigned char b){
;MyProject.c,515 :: 		if(stopped && a != 20 && a != 29){
	MOVF       _stopped+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_display54
	MOVF       FARG_display_a+0, 0
	XORLW      20
	BTFSC      STATUS+0, 2
	GOTO       L_display54
	MOVF       FARG_display_a+0, 0
	XORLW      29
	BTFSC      STATUS+0, 2
	GOTO       L_display54
L__display175:
;MyProject.c,517 :: 		a = 20;
	MOVLW      20
	MOVWF      FARG_display_a+0
;MyProject.c,519 :: 		b = 21;
	MOVLW      21
	MOVWF      FARG_display_b+0
;MyProject.c,520 :: 		}
L_display54:
;MyProject.c,522 :: 		lcdByte(0x80, 0);
	MOVLW      128
	MOVWF      FARG_lcdByte_v+0
	CLRF       FARG_lcdByte_rs+0
	CALL       _lcdByte+0
;MyProject.c,524 :: 		for(k = 0; k < 16; k++)
	CLRF       display_k_L0+0
L_display55:
	MOVLW      16
	SUBWF      display_k_L0+0, 0
	BTFSC      STATUS+0, 0
	GOTO       L_display56
;MyProject.c,526 :: 		lcdByte(textLCD[a][k], 4);
	MOVLW      17
	MOVWF      R0+0
	MOVLW      0
	MOVWF      R0+1
	MOVF       FARG_display_a+0, 0
	MOVWF      R4+0
	CLRF       R4+1
	CALL       _Mul_16X16_U+0
	MOVLW      _textLCD+0
	ADDWF      R0+0, 1
	MOVLW      hi_addr(_textLCD+0)
	BTFSC      STATUS+0, 0
	ADDLW      1
	ADDWF      R0+1, 1
	MOVF       display_k_L0+0, 0
	ADDWF      R0+0, 1
	BTFSC      STATUS+0, 0
	INCF       R0+1, 1
	MOVF       R0+0, 0
	MOVWF      ___DoICPAddr+0
	MOVF       R0+1, 0
	MOVWF      ___DoICPAddr+1
	CALL       _____DoICP+0
	MOVWF      FARG_lcdByte_v+0
	MOVLW      4
	MOVWF      FARG_lcdByte_rs+0
	CALL       _lcdByte+0
;MyProject.c,524 :: 		for(k = 0; k < 16; k++)
	INCF       display_k_L0+0, 1
;MyProject.c,526 :: 		lcdByte(textLCD[a][k], 4);
	GOTO       L_display55
L_display56:
;MyProject.c,528 :: 		lcdByte(0xC0, 0);
	MOVLW      192
	MOVWF      FARG_lcdByte_v+0
	CLRF       FARG_lcdByte_rs+0
	CALL       _lcdByte+0
;MyProject.c,530 :: 		for(k = 0; k < 16; k++)
	CLRF       display_k_L0+0
L_display58:
	MOVLW      16
	SUBWF      display_k_L0+0, 0
	BTFSC      STATUS+0, 0
	GOTO       L_display59
;MyProject.c,532 :: 		lcdByte(textLCD[b][k], 4);
	MOVLW      17
	MOVWF      R0+0
	MOVLW      0
	MOVWF      R0+1
	MOVF       FARG_display_b+0, 0
	MOVWF      R4+0
	CLRF       R4+1
	CALL       _Mul_16X16_U+0
	MOVLW      _textLCD+0
	ADDWF      R0+0, 1
	MOVLW      hi_addr(_textLCD+0)
	BTFSC      STATUS+0, 0
	ADDLW      1
	ADDWF      R0+1, 1
	MOVF       display_k_L0+0, 0
	ADDWF      R0+0, 1
	BTFSC      STATUS+0, 0
	INCF       R0+1, 1
	MOVF       R0+0, 0
	MOVWF      ___DoICPAddr+0
	MOVF       R0+1, 0
	MOVWF      ___DoICPAddr+1
	CALL       _____DoICP+0
	MOVWF      FARG_lcdByte_v+0
	MOVLW      4
	MOVWF      FARG_lcdByte_rs+0
	CALL       _lcdByte+0
;MyProject.c,530 :: 		for(k = 0; k < 16; k++)
	INCF       display_k_L0+0, 1
;MyProject.c,532 :: 		lcdByte(textLCD[b][k], 4);
	GOTO       L_display58
L_display59:
;MyProject.c,534 :: 		if(b == 3){
	MOVF       FARG_display_b+0, 0
	XORLW      3
	BTFSS      STATUS+0, 2
	GOTO       L_display61
;MyProject.c,536 :: 		lcdByte(0xCA, 0);
	MOVLW      202
	MOVWF      FARG_lcdByte_v+0
	CLRF       FARG_lcdByte_rs+0
	CALL       _lcdByte+0
;MyProject.c,538 :: 		lcdByte('0' + cupSize, 4);
	MOVF       _cupSize+0, 0
	ADDLW      48
	MOVWF      FARG_lcdByte_v+0
	MOVLW      4
	MOVWF      FARG_lcdByte_rs+0
	CALL       _lcdByte+0
;MyProject.c,539 :: 		}
L_display61:
;MyProject.c,540 :: 		}
L_end_display:
	RETURN
; end of _display

_cycleDelay:

;MyProject.c,544 :: 		void cycleDelay(unsigned int ms){
;MyProject.c,546 :: 		while(ms >= 5 && !stopped && !cancelRun){
L_cycleDelay62:
	MOVLW      0
	SUBWF      FARG_cycleDelay_ms+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__cycleDelay211
	MOVLW      5
	SUBWF      FARG_cycleDelay_ms+0, 0
L__cycleDelay211:
	BTFSS      STATUS+0, 0
	GOTO       L_cycleDelay63
	MOVF       _stopped+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_cycleDelay63
	MOVF       _cancelRun+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_cycleDelay63
L__cycleDelay176:
;MyProject.c,548 :: 		checkStop();
	CALL       _checkStop+0
;MyProject.c,550 :: 		if(stopped)
	MOVF       _stopped+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_cycleDelay66
;MyProject.c,552 :: 		return;
	GOTO       L_end_cycleDelay
L_cycleDelay66:
;MyProject.c,554 :: 		myusDelay(5000);
	MOVLW      136
	MOVWF      FARG_myusDelay_n+0
	MOVLW      19
	MOVWF      FARG_myusDelay_n+1
	CALL       _myusDelay+0
;MyProject.c,556 :: 		ms -= 5;
	MOVLW      5
	SUBWF      FARG_cycleDelay_ms+0, 1
	BTFSS      STATUS+0, 0
	DECF       FARG_cycleDelay_ms+1, 1
;MyProject.c,558 :: 		if(PORTB & 0x02){
	BTFSS      PORTB+0, 1
	GOTO       L_cycleDelay67
;MyProject.c,560 :: 		if(!startReleased){
	MOVF       _startReleased+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_cycleDelay68
;MyProject.c,562 :: 		count++;
	INCF       _count+0, 1
;MyProject.c,564 :: 		if(count >= 4){
	MOVLW      4
	SUBWF      _count+0, 0
	BTFSS      STATUS+0, 0
	GOTO       L_cycleDelay69
;MyProject.c,566 :: 		startReleased = 1;
	MOVLW      1
	MOVWF      _startReleased+0
;MyProject.c,568 :: 		count = 0;
	CLRF       _count+0
;MyProject.c,569 :: 		}
L_cycleDelay69:
;MyProject.c,570 :: 		}
	GOTO       L_cycleDelay70
L_cycleDelay68:
;MyProject.c,574 :: 		count = 0;
	CLRF       _count+0
L_cycleDelay70:
;MyProject.c,575 :: 		}
	GOTO       L_cycleDelay71
L_cycleDelay67:
;MyProject.c,577 :: 		else if(startReleased){
	MOVF       _startReleased+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_cycleDelay72
;MyProject.c,579 :: 		count++;
	INCF       _count+0, 1
;MyProject.c,581 :: 		if(count >= 3)
	MOVLW      3
	SUBWF      _count+0, 0
	BTFSS      STATUS+0, 0
	GOTO       L_cycleDelay73
;MyProject.c,583 :: 		cancelRun = 1;
	MOVLW      1
	MOVWF      _cancelRun+0
L_cycleDelay73:
;MyProject.c,584 :: 		}
	GOTO       L_cycleDelay74
L_cycleDelay72:
;MyProject.c,588 :: 		count = 0;
	CLRF       _count+0
L_cycleDelay74:
L_cycleDelay71:
;MyProject.c,589 :: 		}
	GOTO       L_cycleDelay62
L_cycleDelay63:
;MyProject.c,590 :: 		}
L_end_cycleDelay:
	RETURN
; end of _cycleDelay

_moveGate:

;MyProject.c,595 :: 		void moveGate(unsigned char opening){
;MyProject.c,599 :: 		stopOutputs();
	CALL       _stopOutputs+0
;MyProject.c,601 :: 		for(k = 0; k < 25 && !stopped; k++){
	CLRF       moveGate_k_L0+0
L_moveGate75:
	MOVLW      25
	SUBWF      moveGate_k_L0+0, 0
	BTFSC      STATUS+0, 0
	GOTO       L_moveGate76
	MOVF       _stopped+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_moveGate76
L__moveGate182:
;MyProject.c,603 :: 		T1CON = 0x10;
	MOVLW      16
	MOVWF      T1CON+0
;MyProject.c,605 :: 		TMR1H = 0;
	CLRF       TMR1H+0
;MyProject.c,607 :: 		TMR1L = 0;
	CLRF       TMR1L+0
;MyProject.c,611 :: 		CCPR2H = 0x01;
	MOVLW      1
	MOVWF      CCPR2H+0
;MyProject.c,613 :: 		CCPR2L = 0xF4;
	MOVLW      244
	MOVWF      CCPR2L+0
;MyProject.c,615 :: 		PIR2 = PIR2 & 0xFE;
	MOVLW      254
	ANDWF      PIR2+0, 1
;MyProject.c,617 :: 		INTCON = INTCON & 0x7F;
	MOVLW      127
	ANDWF      INTCON+0, 1
;MyProject.c,619 :: 		if(!stopped && !(PORTB & 0x01) &&
	MOVF       _stopped+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_moveGate82
	BTFSC      PORTB+0, 0
	GOTO       L_moveGate82
;MyProject.c,620 :: 		!(INTCON & 0x02)){
	BTFSC      INTCON+0, 1
	GOTO       L_moveGate82
L__moveGate181:
;MyProject.c,622 :: 		CCP2CON = 0x08;
	MOVLW      8
	MOVWF      CCP2CON+0
;MyProject.c,624 :: 		T1CON = 0x11;
	MOVLW      17
	MOVWF      T1CON+0
;MyProject.c,625 :: 		}
	GOTO       L_moveGate83
L_moveGate82:
;MyProject.c,629 :: 		stopped = 1;
	MOVLW      1
	MOVWF      _stopped+0
L_moveGate83:
;MyProject.c,631 :: 		INTCON = INTCON | 0x80;
	BSF        INTCON+0, 7
;MyProject.c,633 :: 		while(!(PIR2 & 0x01) && !stopped){
L_moveGate84:
	BTFSC      PIR2+0, 0
	GOTO       L_moveGate85
	MOVF       _stopped+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_moveGate85
L__moveGate180:
;MyProject.c,635 :: 		if(TMR1H >= 4){
	MOVLW      4
	SUBWF      TMR1H+0, 0
	BTFSS      STATUS+0, 0
	GOTO       L_moveGate88
;MyProject.c,637 :: 		servoFault = 1;
	MOVLW      1
	MOVWF      _servoFault+0
;MyProject.c,639 :: 		stopped = 1;
	MOVLW      1
	MOVWF      _stopped+0
;MyProject.c,640 :: 		}
L_moveGate88:
;MyProject.c,641 :: 		}
	GOTO       L_moveGate84
L_moveGate85:
;MyProject.c,643 :: 		if(stopped){
	MOVF       _stopped+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_moveGate89
;MyProject.c,645 :: 		stopOutputs();
	CALL       _stopOutputs+0
;MyProject.c,647 :: 		return;
	GOTO       L_end_moveGate
;MyProject.c,648 :: 		}
L_moveGate89:
;MyProject.c,650 :: 		if(opening){
	MOVF       FARG_moveGate_opening+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_moveGate90
;MyProject.c,654 :: 		CCPR2H = 0x09;
	MOVLW      9
	MOVWF      CCPR2H+0
;MyProject.c,656 :: 		CCPR2L = 0xC4;
	MOVLW      196
	MOVWF      CCPR2L+0
;MyProject.c,657 :: 		}
	GOTO       L_moveGate91
L_moveGate90:
;MyProject.c,663 :: 		CCPR2H = 0x05;
	MOVLW      5
	MOVWF      CCPR2H+0
;MyProject.c,665 :: 		CCPR2L = 0xDC;
	MOVLW      220
	MOVWF      CCPR2L+0
;MyProject.c,666 :: 		}
L_moveGate91:
;MyProject.c,668 :: 		PIR2 = PIR2 & 0xFE;
	MOVLW      254
	ANDWF      PIR2+0, 1
;MyProject.c,670 :: 		INTCON = INTCON & 0x7F;
	MOVLW      127
	ANDWF      INTCON+0, 1
;MyProject.c,672 :: 		if(!stopped && !(PORTB & 0x01) &&
	MOVF       _stopped+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_moveGate94
	BTFSC      PORTB+0, 0
	GOTO       L_moveGate94
;MyProject.c,673 :: 		!(INTCON & 0x02))
	BTFSC      INTCON+0, 1
	GOTO       L_moveGate94
L__moveGate179:
;MyProject.c,675 :: 		CCP2CON = 0x09;
	MOVLW      9
	MOVWF      CCP2CON+0
	GOTO       L_moveGate95
L_moveGate94:
;MyProject.c,679 :: 		stopped = 1;
	MOVLW      1
	MOVWF      _stopped+0
L_moveGate95:
;MyProject.c,681 :: 		INTCON = INTCON | 0x80;
	BSF        INTCON+0, 7
;MyProject.c,683 :: 		while(!(PIR2 & 0x01) && !stopped){
L_moveGate96:
	BTFSC      PIR2+0, 0
	GOTO       L_moveGate97
	MOVF       _stopped+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_moveGate97
L__moveGate178:
;MyProject.c,685 :: 		if(TMR1H >= 12){
	MOVLW      12
	SUBWF      TMR1H+0, 0
	BTFSS      STATUS+0, 0
	GOTO       L_moveGate100
;MyProject.c,687 :: 		servoFault = 1;
	MOVLW      1
	MOVWF      _servoFault+0
;MyProject.c,689 :: 		stopped = 1;
	MOVLW      1
	MOVWF      _stopped+0
;MyProject.c,690 :: 		}
L_moveGate100:
;MyProject.c,691 :: 		}
	GOTO       L_moveGate96
L_moveGate97:
;MyProject.c,693 :: 		CCP2CON = 0x00;
	CLRF       CCP2CON+0
;MyProject.c,695 :: 		PORTC = 0x00;
	CLRF       PORTC+0
;MyProject.c,697 :: 		T1CON = 0x10;
	MOVLW      16
	MOVWF      T1CON+0
;MyProject.c,699 :: 		if(stopped)
	MOVF       _stopped+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_moveGate101
;MyProject.c,701 :: 		return;
	GOTO       L_end_moveGate
L_moveGate101:
;MyProject.c,703 :: 		if(opening){
	MOVF       FARG_moveGate_opening+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_moveGate102
;MyProject.c,705 :: 		cycleDelay(15);
	MOVLW      15
	MOVWF      FARG_cycleDelay_ms+0
	MOVLW      0
	MOVWF      FARG_cycleDelay_ms+1
	CALL       _cycleDelay+0
;MyProject.c,707 :: 		if(cancelRun || stopped)
	MOVF       _cancelRun+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__moveGate177
	MOVF       _stopped+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__moveGate177
	GOTO       L_moveGate105
L__moveGate177:
;MyProject.c,709 :: 		return;
	GOTO       L_end_moveGate
L_moveGate105:
;MyProject.c,711 :: 		myusDelay(2500);
	MOVLW      196
	MOVWF      FARG_myusDelay_n+0
	MOVLW      9
	MOVWF      FARG_myusDelay_n+1
	CALL       _myusDelay+0
;MyProject.c,712 :: 		}
	GOTO       L_moveGate106
L_moveGate102:
;MyProject.c,716 :: 		myusDelay(18500u);
	MOVLW      68
	MOVWF      FARG_myusDelay_n+0
	MOVLW      72
	MOVWF      FARG_myusDelay_n+1
	CALL       _myusDelay+0
L_moveGate106:
;MyProject.c,601 :: 		for(k = 0; k < 25 && !stopped; k++){
	INCF       moveGate_k_L0+0, 1
;MyProject.c,717 :: 		}
	GOTO       L_moveGate75
L_moveGate76:
;MyProject.c,718 :: 		}
L_end_moveGate:
	RETURN
; end of _moveGate

_startTimer1:

;MyProject.c,722 :: 		void startTimer1(void){
;MyProject.c,724 :: 		T1CON = 0x10;
	MOVLW      16
	MOVWF      T1CON+0
;MyProject.c,726 :: 		TMR1H = 0;
	CLRF       TMR1H+0
;MyProject.c,728 :: 		TMR1L = 0;
	CLRF       TMR1L+0
;MyProject.c,730 :: 		T1CON = 0x11;
	MOVLW      17
	MOVWF      T1CON+0
;MyProject.c,731 :: 		}
L_end_startTimer1:
	RETURN
; end of _startTimer1

_readDistance:

;MyProject.c,737 :: 		unsigned char readDistance(void){
;MyProject.c,741 :: 		if(PORTA & 0x02)
	BTFSS      PORTA+0, 1
	GOTO       L_readDistance107
;MyProject.c,743 :: 		return 16;
	MOVLW      16
	MOVWF      R0+0
	GOTO       L_end_readDistance
L_readDistance107:
;MyProject.c,745 :: 		PORTA = 0x00;
	CLRF       PORTA+0
;MyProject.c,747 :: 		myusDelay(2);
	MOVLW      2
	MOVWF      FARG_myusDelay_n+0
	MOVLW      0
	MOVWF      FARG_myusDelay_n+1
	CALL       _myusDelay+0
;MyProject.c,749 :: 		PORTA = 0x04;
	MOVLW      4
	MOVWF      PORTA+0
;MyProject.c,751 :: 		myusDelay(10);
	MOVLW      10
	MOVWF      FARG_myusDelay_n+0
	MOVLW      0
	MOVWF      FARG_myusDelay_n+1
	CALL       _myusDelay+0
;MyProject.c,753 :: 		PORTA = 0x00;
	CLRF       PORTA+0
;MyProject.c,755 :: 		startTimer1();
	CALL       _startTimer1+0
;MyProject.c,757 :: 		while(!(PORTA & 0x02)){
L_readDistance108:
	BTFSC      PORTA+0, 1
	GOTO       L_readDistance109
;MyProject.c,759 :: 		if(stopped || TMR1H >= 100){
	MOVF       _stopped+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__readDistance185
	MOVLW      100
	SUBWF      TMR1H+0, 0
	BTFSC      STATUS+0, 0
	GOTO       L__readDistance185
	GOTO       L_readDistance112
L__readDistance185:
;MyProject.c,761 :: 		T1CON = 0x10;
	MOVLW      16
	MOVWF      T1CON+0
;MyProject.c,763 :: 		return 14;
	MOVLW      14
	MOVWF      R0+0
	GOTO       L_end_readDistance
;MyProject.c,764 :: 		}
L_readDistance112:
;MyProject.c,765 :: 		}
	GOTO       L_readDistance108
L_readDistance109:
;MyProject.c,767 :: 		startTimer1();
	CALL       _startTimer1+0
;MyProject.c,769 :: 		while(PORTA & 0x02){
L_readDistance113:
	BTFSS      PORTA+0, 1
	GOTO       L_readDistance114
;MyProject.c,771 :: 		if(stopped || TMR1H >= 100){
	MOVF       _stopped+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__readDistance184
	MOVLW      100
	SUBWF      TMR1H+0, 0
	BTFSC      STATUS+0, 0
	GOTO       L__readDistance184
	GOTO       L_readDistance117
L__readDistance184:
;MyProject.c,773 :: 		T1CON = 0x10;
	MOVLW      16
	MOVWF      T1CON+0
;MyProject.c,775 :: 		return 16;
	MOVLW      16
	MOVWF      R0+0
	GOTO       L_end_readDistance
;MyProject.c,776 :: 		}
L_readDistance117:
;MyProject.c,777 :: 		}
	GOTO       L_readDistance113
L_readDistance114:
;MyProject.c,779 :: 		T1CON = 0x10;
	MOVLW      16
	MOVWF      T1CON+0
;MyProject.c,781 :: 		widthUs = (unsigned int)TMR1H * 256u + TMR1L;
	MOVF       TMR1H+0, 0
	MOVWF      R3+0
	CLRF       R3+1
	MOVF       R3+0, 0
	MOVWF      R0+1
	CLRF       R0+0
	MOVF       TMR1L+0, 0
	ADDWF      R0+0, 0
	MOVWF      R2+0
	MOVF       R0+1, 0
	BTFSC      STATUS+0, 0
	ADDLW      1
	MOVWF      R2+1
	MOVF       R2+0, 0
	MOVWF      readDistance_widthUs_L0+0
	MOVF       R2+1, 0
	MOVWF      readDistance_widthUs_L0+1
;MyProject.c,783 :: 		if(widthUs < 116 || widthUs > 5800)
	MOVLW      0
	SUBWF      R2+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__readDistance215
	MOVLW      116
	SUBWF      R2+0, 0
L__readDistance215:
	BTFSS      STATUS+0, 0
	GOTO       L__readDistance183
	MOVF       readDistance_widthUs_L0+1, 0
	SUBLW      22
	BTFSS      STATUS+0, 2
	GOTO       L__readDistance216
	MOVF       readDistance_widthUs_L0+0, 0
	SUBLW      168
L__readDistance216:
	BTFSS      STATUS+0, 0
	GOTO       L__readDistance183
	GOTO       L_readDistance120
L__readDistance183:
;MyProject.c,785 :: 		return 15;
	MOVLW      15
	MOVWF      R0+0
	GOTO       L_end_readDistance
L_readDistance120:
;MyProject.c,787 :: 		return 0;
	CLRF       R0+0
;MyProject.c,788 :: 		}
L_end_readDistance:
	RETURN
; end of _readDistance

_checkSensors:

;MyProject.c,792 :: 		unsigned char checkSensors(void){
;MyProject.c,800 :: 		if(stopped || (PORTA & 0x08))
	MOVF       _stopped+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__checkSensors190
	BTFSC      PORTA+0, 3
	GOTO       L__checkSensors190
	GOTO       L_checkSensors123
L__checkSensors190:
;MyProject.c,802 :: 		return 12;
	MOVLW      12
	MOVWF      R0+0
	GOTO       L_end_checkSensors
L_checkSensors123:
;MyProject.c,806 :: 		PORTA = 0x20;
	MOVLW      32
	MOVWF      PORTA+0
;MyProject.c,808 :: 		mymsDelay(20);
	MOVLW      20
	MOVWF      FARG_mymsDelay_ms+0
	MOVLW      0
	MOVWF      FARG_mymsDelay_ms+1
	CALL       _mymsDelay+0
;MyProject.c,812 :: 		ADCON0 = ADCON0 | 0x04;
	BSF        ADCON0+0, 2
;MyProject.c,814 :: 		for(n = 0; n < 100; n++){
	CLRF       checkSensors_n_L0+0
L_checkSensors124:
	MOVLW      100
	SUBWF      checkSensors_n_L0+0, 0
	BTFSC      STATUS+0, 0
	GOTO       L_checkSensors125
;MyProject.c,816 :: 		if(!(ADCON0 & 0x04) || stopped)
	BTFSS      ADCON0+0, 2
	GOTO       L__checkSensors189
	MOVF       _stopped+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__checkSensors189
	GOTO       L_checkSensors129
L__checkSensors189:
;MyProject.c,818 :: 		break;
	GOTO       L_checkSensors125
L_checkSensors129:
;MyProject.c,820 :: 		myusDelay(5);
	MOVLW      5
	MOVWF      FARG_myusDelay_n+0
	MOVLW      0
	MOVWF      FARG_myusDelay_n+1
	CALL       _myusDelay+0
;MyProject.c,814 :: 		for(n = 0; n < 100; n++){
	INCF       checkSensors_n_L0+0, 1
;MyProject.c,821 :: 		}
	GOTO       L_checkSensors124
L_checkSensors125:
;MyProject.c,823 :: 		PORTA = 0x00;
	CLRF       PORTA+0
;MyProject.c,825 :: 		if(stopped || (ADCON0 & 0x04)){
	MOVF       _stopped+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__checkSensors188
	BTFSC      ADCON0+0, 2
	GOTO       L__checkSensors188
	GOTO       L_checkSensors132
L__checkSensors188:
;MyProject.c,827 :: 		ADCON0 = 0x81;
	MOVLW      129
	MOVWF      ADCON0+0
;MyProject.c,829 :: 		return 26;
	MOVLW      26
	MOVWF      R0+0
	GOTO       L_end_checkSensors
;MyProject.c,830 :: 		}
L_checkSensors132:
;MyProject.c,832 :: 		level = (unsigned int)ADRESH * 256u + ADRESL;
	MOVF       ADRESH+0, 0
	MOVWF      R3+0
	CLRF       R3+1
	MOVF       R3+0, 0
	MOVWF      R0+1
	CLRF       R0+0
	MOVF       ADRESL+0, 0
	ADDWF      R0+0, 0
	MOVWF      R2+0
	MOVF       R0+1, 0
	BTFSC      STATUS+0, 0
	ADDLW      1
	MOVWF      R2+1
;MyProject.c,834 :: 		if(level < 300)
	MOVLW      1
	SUBWF      R2+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__checkSensors218
	MOVLW      44
	SUBWF      R2+0, 0
L__checkSensors218:
	BTFSC      STATUS+0, 0
	GOTO       L_checkSensors133
;MyProject.c,836 :: 		return 13;
	MOVLW      13
	MOVWF      R0+0
	GOTO       L_end_checkSensors
L_checkSensors133:
;MyProject.c,840 :: 		result = readDistance();
	CALL       _readDistance+0
	MOVF       R0+0, 0
	MOVWF      checkSensors_result_L0+0
;MyProject.c,843 :: 		(result == 14 || result == 16)){
	MOVF       _stopped+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_checkSensors138
	MOVF       checkSensors_result_L0+0, 0
	XORLW      14
	BTFSC      STATUS+0, 2
	GOTO       L__checkSensors187
	MOVF       checkSensors_result_L0+0, 0
	XORLW      16
	BTFSC      STATUS+0, 2
	GOTO       L__checkSensors187
	GOTO       L_checkSensors138
L__checkSensors187:
L__checkSensors186:
;MyProject.c,845 :: 		mymsDelay(80);
	MOVLW      80
	MOVWF      FARG_mymsDelay_ms+0
	MOVLW      0
	MOVWF      FARG_mymsDelay_ms+1
	CALL       _mymsDelay+0
;MyProject.c,847 :: 		if(!stopped)
	MOVF       _stopped+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_checkSensors139
;MyProject.c,849 :: 		result = readDistance();
	CALL       _readDistance+0
	MOVF       R0+0, 0
	MOVWF      checkSensors_result_L0+0
L_checkSensors139:
;MyProject.c,850 :: 		}
L_checkSensors138:
;MyProject.c,852 :: 		if(PORTA & 0x08)
	BTFSS      PORTA+0, 3
	GOTO       L_checkSensors140
;MyProject.c,854 :: 		return 12;
	MOVLW      12
	MOVWF      R0+0
	GOTO       L_end_checkSensors
L_checkSensors140:
;MyProject.c,856 :: 		return result;
	MOVF       checkSensors_result_L0+0, 0
	MOVWF      R0+0
;MyProject.c,857 :: 		}
L_end_checkSensors:
	RETURN
; end of _checkSensors

_brew:

;MyProject.c,861 :: 		void brew(void){
;MyProject.c,865 :: 		stopOutputs();
	CALL       _stopOutputs+0
;MyProject.c,867 :: 		PORTE = 0x02;
	MOVLW      2
	MOVWF      PORTE+0
;MyProject.c,869 :: 		display(4, 5);
	MOVLW      4
	MOVWF      FARG_display_a+0
	MOVLW      5
	MOVWF      FARG_display_b+0
	CALL       _display+0
;MyProject.c,871 :: 		err = checkSensors();
	CALL       _checkSensors+0
	MOVF       R0+0, 0
	MOVWF      brew_err_L0+0
;MyProject.c,873 :: 		if(stopped)
	MOVF       _stopped+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_brew141
;MyProject.c,875 :: 		return;
	GOTO       L_end_brew
L_brew141:
;MyProject.c,877 :: 		if(err){
	MOVF       brew_err_L0+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_brew142
;MyProject.c,879 :: 		PORTE = 0x04;
	MOVLW      4
	MOVWF      PORTE+0
;MyProject.c,881 :: 		display(err, 17);
	MOVF       brew_err_L0+0, 0
	MOVWF      FARG_display_a+0
	MOVLW      17
	MOVWF      FARG_display_b+0
	CALL       _display+0
;MyProject.c,883 :: 		return;
	GOTO       L_end_brew
;MyProject.c,884 :: 		}
L_brew142:
;MyProject.c,886 :: 		startReleased = 0;
	CLRF       _startReleased+0
;MyProject.c,888 :: 		count = 0;
	CLRF       _count+0
;MyProject.c,890 :: 		cancelRun = 0;
	CLRF       _cancelRun+0
;MyProject.c,894 :: 		display(6, 3);
	MOVLW      6
	MOVWF      FARG_display_a+0
	MOVLW      3
	MOVWF      FARG_display_b+0
	CALL       _display+0
;MyProject.c,896 :: 		moveGate(1);
	MOVLW      1
	MOVWF      FARG_moveGate_opening+0
	CALL       _moveGate+0
;MyProject.c,898 :: 		cycleDelay(200);
	MOVLW      200
	MOVWF      FARG_cycleDelay_ms+0
	CLRF       FARG_cycleDelay_ms+1
	CALL       _cycleDelay+0
;MyProject.c,902 :: 		if(!stopped && !cancelRun){
	MOVF       _stopped+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_brew145
	MOVF       _cancelRun+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_brew145
L__brew196:
;MyProject.c,904 :: 		display(7, 3);
	MOVLW      7
	MOVWF      FARG_display_a+0
	MOVLW      3
	MOVWF      FARG_display_b+0
	CALL       _display+0
;MyProject.c,906 :: 		setOutputs(0x01, 0);
	MOVLW      1
	MOVWF      FARG_setOutputs_pins+0
	CLRF       FARG_setOutputs_pumpEnable+0
	CALL       _setOutputs+0
;MyProject.c,908 :: 		mymsDelay(2);
	MOVLW      2
	MOVWF      FARG_mymsDelay_ms+0
	MOVLW      0
	MOVWF      FARG_mymsDelay_ms+1
	CALL       _mymsDelay+0
;MyProject.c,910 :: 		setOutputs(0x01, 1);
	MOVLW      1
	MOVWF      FARG_setOutputs_pins+0
	MOVLW      1
	MOVWF      FARG_setOutputs_pumpEnable+0
	CALL       _setOutputs+0
;MyProject.c,916 :: 		cycleDelay((unsigned int)cupSize * 2000u);
	MOVF       _cupSize+0, 0
	MOVWF      R0+0
	CLRF       R0+1
	MOVLW      208
	MOVWF      R4+0
	MOVLW      7
	MOVWF      R4+1
	CALL       _Mul_16X16_U+0
	MOVF       R0+0, 0
	MOVWF      FARG_cycleDelay_ms+0
	MOVF       R0+1, 0
	MOVWF      FARG_cycleDelay_ms+1
	CALL       _cycleDelay+0
;MyProject.c,918 :: 		stopOutputs();
	CALL       _stopOutputs+0
;MyProject.c,920 :: 		cycleDelay(200);
	MOVLW      200
	MOVWF      FARG_cycleDelay_ms+0
	CLRF       FARG_cycleDelay_ms+1
	CALL       _cycleDelay+0
;MyProject.c,921 :: 		}
L_brew145:
;MyProject.c,923 :: 		if(stopped)
	MOVF       _stopped+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_brew146
;MyProject.c,925 :: 		return;
	GOTO       L_end_brew
L_brew146:
;MyProject.c,929 :: 		display(8, 3);
	MOVLW      8
	MOVWF      FARG_display_a+0
	MOVLW      3
	MOVWF      FARG_display_b+0
	CALL       _display+0
;MyProject.c,931 :: 		moveGate(0);
	CLRF       FARG_moveGate_opening+0
	CALL       _moveGate+0
;MyProject.c,933 :: 		if(!stopped && !cancelRun){
	MOVF       _stopped+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_brew149
	MOVF       _cancelRun+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_brew149
L__brew195:
;MyProject.c,935 :: 		display(9, 3);
	MOVLW      9
	MOVWF      FARG_display_a+0
	MOVLW      3
	MOVWF      FARG_display_b+0
	CALL       _display+0
;MyProject.c,937 :: 		cycleDelay(1500);
	MOVLW      220
	MOVWF      FARG_cycleDelay_ms+0
	MOVLW      5
	MOVWF      FARG_cycleDelay_ms+1
	CALL       _cycleDelay+0
;MyProject.c,938 :: 		}
L_brew149:
;MyProject.c,942 :: 		if(!stopped && !cancelRun){
	MOVF       _stopped+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_brew152
	MOVF       _cancelRun+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_brew152
L__brew194:
;MyProject.c,944 :: 		display(10, 3);
	MOVLW      10
	MOVWF      FARG_display_a+0
	MOVLW      3
	MOVWF      FARG_display_b+0
	CALL       _display+0
;MyProject.c,946 :: 		setOutputs(0x10, 0);
	MOVLW      16
	MOVWF      FARG_setOutputs_pins+0
	CLRF       FARG_setOutputs_pumpEnable+0
	CALL       _setOutputs+0
;MyProject.c,948 :: 		mymsDelay(2);
	MOVLW      2
	MOVWF      FARG_mymsDelay_ms+0
	MOVLW      0
	MOVWF      FARG_mymsDelay_ms+1
	CALL       _mymsDelay+0
;MyProject.c,950 :: 		setOutputs(0x50, 0);
	MOVLW      80
	MOVWF      FARG_setOutputs_pins+0
	CLRF       FARG_setOutputs_pumpEnable+0
	CALL       _setOutputs+0
;MyProject.c,952 :: 		cycleDelay(3000);
	MOVLW      184
	MOVWF      FARG_cycleDelay_ms+0
	MOVLW      11
	MOVWF      FARG_cycleDelay_ms+1
	CALL       _cycleDelay+0
;MyProject.c,954 :: 		stopOutputs();
	CALL       _stopOutputs+0
;MyProject.c,956 :: 		cycleDelay(300);
	MOVLW      44
	MOVWF      FARG_cycleDelay_ms+0
	MOVLW      1
	MOVWF      FARG_cycleDelay_ms+1
	CALL       _cycleDelay+0
;MyProject.c,957 :: 		}
L_brew152:
;MyProject.c,959 :: 		stopOutputs();
	CALL       _stopOutputs+0
;MyProject.c,961 :: 		if(stopped)
	MOVF       _stopped+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_brew153
;MyProject.c,963 :: 		return;
	GOTO       L_end_brew
L_brew153:
;MyProject.c,965 :: 		if(cancelRun){
	MOVF       _cancelRun+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_brew154
;MyProject.c,967 :: 		PORTE = 0x04;
	MOVLW      4
	MOVWF      PORTE+0
;MyProject.c,969 :: 		display(24, 25);
	MOVLW      24
	MOVWF      FARG_display_a+0
	MOVLW      25
	MOVWF      FARG_display_b+0
	CALL       _display+0
;MyProject.c,971 :: 		return;
	GOTO       L_end_brew
;MyProject.c,972 :: 		}
L_brew154:
;MyProject.c,976 :: 		err = checkSensors();
	CALL       _checkSensors+0
	MOVF       R0+0, 0
	MOVWF      brew_err_L0+0
;MyProject.c,978 :: 		if(stopped)
	MOVF       _stopped+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_brew155
;MyProject.c,980 :: 		return;
	GOTO       L_end_brew
L_brew155:
;MyProject.c,982 :: 		if(err){
	MOVF       brew_err_L0+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_brew156
;MyProject.c,984 :: 		PORTE = 0x04;
	MOVLW      4
	MOVWF      PORTE+0
;MyProject.c,986 :: 		display(18, err);
	MOVLW      18
	MOVWF      FARG_display_a+0
	MOVF       brew_err_L0+0, 0
	MOVWF      FARG_display_b+0
	CALL       _display+0
;MyProject.c,988 :: 		return;
	GOTO       L_end_brew
;MyProject.c,989 :: 		}
L_brew156:
;MyProject.c,993 :: 		PORTE = 0x01;
	MOVLW      1
	MOVWF      PORTE+0
;MyProject.c,995 :: 		display(11, 3);
	MOVLW      11
	MOVWF      FARG_display_a+0
	MOVLW      3
	MOVWF      FARG_display_b+0
	CALL       _display+0
;MyProject.c,1002 :: 		INTCON = INTCON & 0x7F;
	MOVLW      127
	ANDWF      INTCON+0, 1
;MyProject.c,1004 :: 		if(!stopped && !(PORTB & 0x01) &&
	MOVF       _stopped+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_brew159
	BTFSC      PORTB+0, 0
	GOTO       L_brew159
;MyProject.c,1005 :: 		!(INTCON & 0x02)){
	BTFSC      INTCON+0, 1
	GOTO       L_brew159
L__brew193:
;MyProject.c,1007 :: 		buzzerCount = 0;
	CLRF       _buzzerCount+0
;MyProject.c,1009 :: 		buzzerDone = 0;
	CLRF       _buzzerDone+0
;MyProject.c,1011 :: 		PORTC = 0x80;
	MOVLW      128
	MOVWF      PORTC+0
;MyProject.c,1013 :: 		TMR0 = 0;
	CLRF       TMR0+0
;MyProject.c,1015 :: 		INTCON = INTCON & 0xFB;
	MOVLW      251
	ANDWF      INTCON+0, 1
;MyProject.c,1017 :: 		INTCON = INTCON | 0x20;
	BSF        INTCON+0, 5
;MyProject.c,1018 :: 		}
	GOTO       L_brew160
L_brew159:
;MyProject.c,1022 :: 		stopped = 1;
	MOVLW      1
	MOVWF      _stopped+0
;MyProject.c,1024 :: 		PORTC = 0x00;
	CLRF       PORTC+0
;MyProject.c,1025 :: 		}
L_brew160:
;MyProject.c,1027 :: 		INTCON = INTCON | 0x80;
	BSF        INTCON+0, 7
;MyProject.c,1031 :: 		while((INTCON & 0x20) && !stopped){
L_brew161:
	BTFSS      INTCON+0, 5
	GOTO       L_brew162
	MOVF       _stopped+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_brew162
L__brew192:
;MyProject.c,1033 :: 		checkStop();
	CALL       _checkStop+0
;MyProject.c,1034 :: 		}
	GOTO       L_brew161
L_brew162:
;MyProject.c,1036 :: 		INTCON = INTCON & 0xDB;
	MOVLW      219
	ANDWF      INTCON+0, 1
;MyProject.c,1038 :: 		stopOutputs();
	CALL       _stopOutputs+0
;MyProject.c,1042 :: 		if(buzzerDone && !stopped){
	MOVF       _buzzerDone+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_brew167
	MOVF       _stopped+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_brew167
L__brew191:
;MyProject.c,1044 :: 		buzzerDone = 0;
	CLRF       _buzzerDone+0
;MyProject.c,1046 :: 		checkStop();
	CALL       _checkStop+0
;MyProject.c,1048 :: 		if(!stopped)
	MOVF       _stopped+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_brew168
;MyProject.c,1050 :: 		display(2, 3);
	MOVLW      2
	MOVWF      FARG_display_a+0
	MOVLW      3
	MOVWF      FARG_display_b+0
	CALL       _display+0
L_brew168:
;MyProject.c,1051 :: 		}
L_brew167:
;MyProject.c,1052 :: 		}
L_end_brew:
	RETURN
; end of _brew
