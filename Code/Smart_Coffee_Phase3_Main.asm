
;==============================================================================
; 22442 Embedded Systems - Smart Coffee Serving Station
; PHASE 3 main program in PIC16F877A assembly (4 MHz XT crystal)
; Same behaviour as Smart_Coffee_Phase3_Main_Short.c
;
; PIN MAP
;   RA0/AN0 water sensor (analog)     RA5 water sensor power (output)
;   RA1 HC-SR04 ECHO (via 1k)         RA2 HC-SR04 TRIG
;   RA3 IR cup sensor (LOW = cup)
;   RB0/INT0 E-STOP (LOW = pressed)   RB1 START    RB2 CUP SIZE
;   RC0 IN1, RC3 IN2, RC2 ENA (CCP1 PWM, pump)
;   RC4 IN3, RC5 IN4, RC6 ENB (stirrer ON/OFF)
;   RC1 servo (CCP2 compare + Timer1)   RC7 buzzer transistor
;   RD2 RS, RD3 E, RD4..RD7 LCD D4..D7 (4-bit, RW to GND)
;   RE0 green LED, RE1 yellow LED, RE2 red LED
;==============================================================================
        LIST    P=16F877A
        #include <p16f877a.inc>
        __CONFIG _XT_OSC & _WDT_OFF & _PWRTE_ON & _BODEN_ON & _LVP_OFF & _CPD_OFF & _WRT_OFF & _CP_OFF

; ---- message numbers (16 characters each, see the table at 0x100) ----
M_SMART  equ 0
M_COME   equ 1
M_WELC   equ 2
M_BLANK  equ 3
M_POUR   equ 4
M_LEFT   equ 5
M_E1     equ 6
M_E2     equ 7
M_CUPREM equ 8
M_STOPPED equ 9
M_DONE   equ d'10'
M_LOW    equ d'11'
M_PLACE  equ d'12'
M_PRESS  equ d'13'

        cblock  0x20
        tick            ; +1 every ms (Timer0 interrupt)
        estop           ; 1 = emergency stop pressed
        servo_hi        ; 1 while the servo pin is high
        sp_lo           ; servo pulse (us) low byte
        sp_hi           ; servo pulse high byte
        rs_lo           ; rest of the 20 ms frame, low byte
        rs_hi           ; rest high byte
        lo_t            ; ISR temporaries
        hi_t
        size_sel        ; 0 small, 1 medium, 2 large
        cups            ; 0..9
        water_min       ; ADC threshold (CALIBRATE)
        nlo             ; ms counter for waitms
        nhi
        wt              ; tick copy
        rd1             ; raw delay counters
        rd2
        lc              ; LCD byte
        ln              ; LCD nibble
        pbase           ; message base offset
        pidx            ; character index
        gm              ; table offset
        tmpm
        ta              ; Timer1 copy (ultrasonic)
        t1              ; general temporary
        pm              ; button mask
        low_f           ; 1 = water low
        warn            ; buzzer warning counter
        near_cnt        ; ultrasonic confirmations
        i               ; seconds left
        endc

        cblock  0x70    ; common RAM (visible in every bank)
        w_save
        st_save
        endc

;---------------------- macros ----------------------
WAITMS  macro   k
        movlw   (k) & 0xFF
        movwf   nlo
        movlw   (k) >> 8
        movwf   nhi
        call    waitms
        endm

BEEP    macro   k
        bsf     PORTC,7
        WAITMS  k
        bcf     PORTC,7
        endm

CH      macro   c
        movlw   c
        call    lcd_chr
        endm

SHOW    macro   a,b
        movlw   0x80
        call    lcd_cmd
        movlw   a
        call    puts16
        movlw   0xC0
        call    lcd_cmd
        movlw   b
        call    puts16
        endm

;---------------------- vectors ----------------------
        ORG     0x000
        goto    main
        ORG     0x004
;---------------------- interrupt service routine ----------------------
        movwf   w_save
        swapf   STATUS,w
        movwf   st_save
        clrf    STATUS                  ; bank 0
        btfss   INTCON,INTF             ; INT0 = emergency stop
        goto    isr_t0
        bcf     INTCON,INTF
        movlw   1
        movwf   estop
        clrf    CCP1CON                 ; pump PWM off
        bcf     PORTC,2                 ; ENA low
        bcf     PORTC,6                 ; ENB low
        movlw   0xE8                    ; gate closes: 1000 us
        movwf   sp_lo
        movlw   0x03
        movwf   sp_hi
        movlw   0x38                    ; rest 19000 us
        movwf   rs_lo
        movlw   0x4A
        movwf   rs_hi
isr_t0
        btfss   INTCON,T0IF             ; Timer0 = 1 ms tick
        goto    isr_c2
        bcf     INTCON,T0IF
        movlw   d'131'
        movwf   TMR0
        incf    tick,f
isr_c2
        btfss   PIR2,CCP2IF             ; CCP2 compare match = servo frame
        goto    isr_end
        bcf     PIR2,CCP2IF
        movf    servo_hi,f
        btfsc   STATUS,Z
        goto    pin_up
        clrf    servo_hi                ; pin went low: wait for the rest of 20 ms
        movf    rs_lo,w
        movwf   lo_t
        movf    rs_hi,w
        movwf   hi_t
        goto    addm
pin_up
        movlw   1                       ; pin went high: next match ends the pulse
        movwf   servo_hi
        movf    sp_lo,w
        movwf   lo_t
        movf    sp_hi,w
        movwf   hi_t
addm
        movf    lo_t,w                  ; CCPR2 = CCPR2 + (hi_t:lo_t)
        addwf   CCPR2L,f
        btfsc   STATUS,C
        incf    CCPR2H,f
        movf    hi_t,w
        addwf   CCPR2H,f
isr_end
        swapf   st_save,w
        movwf   STATUS
        swapf   w_save,f
        swapf   w_save,w
        retfie

;---------------------- message table (page 1) ----------------------
        ORG     0x100
msgtab  addwf   PCL,f
        dt      "SMART COFFEE    "      ; 0
        dt      "Come closer...  "      ; 1
        dt      "WELCOME!        "      ; 2
        dt      "                "      ; 3
        dt      "POURING...      "      ; 4
        dt      "Left:   s       "      ; 5
        dt      "E-STOP PRESSED  "      ; 6
        dt      "RELEASE + START "      ; 7
        dt      "CUP REMOVED!    "      ; 8
        dt      "STOPPED         "      ; 9
        dt      "DONE! ENJOY :)  "      ; 10
        dt      "LOW WATER REFILL"      ; 11
        dt      "PLACE A CUP     "      ; 12
        dt      "PRESS START     "      ; 13

;---------------------- code ----------------------
        ORG     0x200

getmsg                                  ; W = offset in table, returns the character
        movwf   gm
        movlw   0x01
        movwf   PCLATH                  ; table is in page 0x100
        movf    gm,w
        call    msgtab
        clrf    PCLATH
        return

puts16                                  ; W = message number, prints 16 characters
        movwf   tmpm
        swapf   tmpm,w
        andlw   0xF0
        movwf   pbase
        clrf    pidx
pl1     movf    pbase,w
        addwf   pidx,w
        call    getmsg
        call    lcd_chr
        incf    pidx,f
        movlw   d'16'
        xorwf   pidx,w
        btfss   STATUS,Z
        goto    pl1
        return

;---------------------- delays ----------------------
waitms                                  ; waits nhi:nlo milliseconds (Timer0 tick), returns early on E-STOP
wm_loop movf    tick,w
        movwf   wt
wm_w    movf    estop,f
        btfss   STATUS,Z
        return
        movf    tick,w
        xorwf   wt,w
        btfsc   STATUS,Z
        goto    wm_w
        movf    nlo,f
        btfsc   STATUS,Z
        decf    nhi,f
        decf    nlo,f
        movf    nlo,w
        iorwf   nhi,w
        btfss   STATUS,Z
        goto    wm_loop
        return

rdly_ms                                 ; raw delay, W = milliseconds (does not use the timer)
        movwf   rd1
rd_o    movlw   d'249'
        movwf   rd2
rd_i    nop
        decfsz  rd2,f
        goto    rd_i
        decfsz  rd1,f
        goto    rd_o
        return

dly50   movlw   d'16'                   ; about 50 us
        movwf   rd2
d50     decfsz  rd2,f
        goto    d50
        return

;---------------------- LCD driver ----------------------
lcd_nib                                 ; W = data in the upper 4 bits
        andlw   0xF0
        movwf   ln
        movf    PORTD,w
        andlw   0x0F
        iorwf   ln,w
        movwf   PORTD
        bsf     PORTD,3                 ; E high
        nop
        bcf     PORTD,3                 ; E low
        return

lcd_cmd movwf   lc
        bcf     PORTD,2                 ; RS = 0
        movf    lc,w
        call    lcd_nib
        swapf   lc,w
        call    lcd_nib
        movlw   2
        goto    rdly_ms

lcd_chr movwf   lc
        bsf     PORTD,2                 ; RS = 1
        movf    lc,w
        call    lcd_nib
        swapf   lc,w
        call    lcd_nib
        goto    dly50

lcd_init
        clrf    PORTD
        movlw   d'40'
        call    rdly_ms
        movlw   0x30
        call    lcd_nib
        movlw   d'5'
        call    rdly_ms
        movlw   0x30
        call    lcd_nib
        movlw   d'2'
        call    rdly_ms
        movlw   0x30
        call    lcd_nib
        movlw   d'2'
        call    rdly_ms
        movlw   0x20                    ; 4-bit mode
        call    lcd_nib
        movlw   d'2'
        call    rdly_ms
        movlw   0x28                    ; 2 lines
        call    lcd_cmd
        movlw   0x0C                    ; display on
        call    lcd_cmd
        movlw   0x06
        call    lcd_cmd
        movlw   0x01                    ; clear
        call    lcd_cmd
        movlw   d'3'
        goto    rdly_ms

;---------------------- servo gate ----------------------
gate_open
        movlw   0xD0                    ; 2000 us
        movwf   sp_lo
        movlw   0x07
        movwf   sp_hi
        movlw   0x50                    ; rest 18000 us
        movwf   rs_lo
        movlw   0x46
        movwf   rs_hi
        return

gate_close
        movlw   0xE8                    ; 1000 us
        movwf   sp_lo
        movlw   0x03
        movwf   sp_hi
        movlw   0x38                    ; rest 19000 us
        movwf   rs_lo
        movlw   0x4A
        movwf   rs_hi
        return

all_off
        clrf    CCP1CON                 ; pump PWM off
        movlw   0x3B                    ; ENA, ENB, buzzer low
        andwf   PORTC,f
        goto    gate_close

;---------------------- inputs ----------------------
person_near                             ; returns W = 1 if something is closer than about 60 cm
        bsf     PORTA,2                 ; TRIG high about 12 us
        movlw   4
        movwf   rd2
pn_t    decfsz  rd2,f
        goto    pn_t
        bcf     PORTA,2
        movf    TMR1H,w                 ; TMR1H changes every 256 us
        movwf   ta
pn1     btfsc   PORTA,1                 ; wait for the echo to start
        goto    pn2
        movf    ta,w
        subwf   TMR1H,w
        sublw   d'100'
        btfsc   STATUS,C
        goto    pn1
        retlw   0                       ; no echo
pn2     movf    TMR1H,w
        movwf   ta
pn3     btfsc   PORTA,1                 ; echo still high?
        goto    pn4
        retlw   1                       ; echo ended in time = near
pn4     movf    ta,w
        subwf   TMR1H,w
        sublw   d'13'
        btfsc   STATUS,C
        goto    pn3
        retlw   0                       ; 14 x 256 us = about 61 cm: too far

water_low                               ; returns W = 1 if the tank is almost empty
        bsf     PORTA,5                 ; power the sensor only while reading
        WAITMS  5
        movlw   0x41                    ; AN0, Fosc/8, ADC on
        movwf   ADCON0
        movlw   9
        movwf   rd2
wl_a    decfsz  rd2,f                   ; acquisition time
        goto    wl_a
        bsf     ADCON0,2                ; GO
wl_w    btfsc   ADCON0,2
        goto    wl_w
        movf    ADRESH,w
        movwf   t1
        bcf     PORTA,5
        movf    water_min,w
        subwf   t1,w                    ; W = reading - minimum
        btfsc   STATUS,C
        retlw   0                       ; reading >= minimum: water ok
        retlw   1

pressed                                 ; W = mask (0x02 START, 0x04 SIZE), returns W = 1 on a debounced press
        movwf   pm
        movf    PORTB,w
        andwf   pm,w
        btfss   STATUS,Z
        retlw   0                       ; not pressed
        WAITMS  d'30'
        movf    PORTB,w
        andwf   pm,w
        btfss   STATUS,Z
        retlw   0                       ; it was a bounce
pr_w    movf    PORTB,w
        andwf   pm,w
        btfsc   STATUS,Z
        goto    pr_w                    ; wait for release
        retlw   1

;---------------------- sequences ----------------------
emergency
        call    all_off
        clrf    estop                   ; so the waits below work
        movlw   0x04                    ; red LED
        movwf   PORTE
        SHOW    M_E1,M_E2
        BEEP    d'300'
em1     btfss   PORTB,0                 ; wait until the E-STOP button is released
        goto    em1
        WAITMS  d'50'
em2     movlw   0x02
        call    pressed                 ; then press START to continue
        xorlw   1
        btfss   STATUS,Z
        goto    em2
        bcf     INTCON,INTF
        clrf    estop
        movlw   0x01
        movwf   PORTE
        return

dispense
        movlw   0x02                    ; yellow LED
        movwf   PORTE
        SHOW    M_POUR,M_LEFT
        call    gate_open
        WAITMS  d'700'
        bsf     PORTC,6                 ; stirrer on (ENB)
        movlw   d'32'                   ; pump duty by size
        movwf   t1
        movf    size_sel,w
        xorlw   1
        movlw   d'37'
        btfsc   STATUS,Z
        movwf   t1
        movf    size_sel,w
        xorlw   2
        movlw   d'44'
        btfsc   STATUS,Z
        movwf   t1
        movf    t1,w
        movwf   CCPR1L
        movlw   0x3C
        movwf   CCP1CON                 ; pump PWM on
        movf    size_sel,w              ; seconds = 3 + 2 x size
        addwf   size_sel,w
        addlw   3
        movwf   i
dl      movlw   0xC6
        call    lcd_cmd
        movf    i,w
        addlw   '0'
        call    lcd_chr
        WAITMS  d'1000'
        movf    estop,f
        btfss   STATUS,Z
        return                          ; E-STOP: the main loop handles it
        btfsc   PORTA,3                 ; IR sees no cup any more
        goto    cup_gone
        decfsz  i,f
        goto    dl
        clrf    CCP1CON                 ; pump off
        bcf     PORTC,2
        WAITMS  d'2000'                 ; stirrer runs 2 s more
        bcf     PORTC,6                 ; stirrer off
        call    gate_close
        WAITMS  d'800'
        movf    estop,f
        btfss   STATUS,Z
        return
        incf    cups,f
        movlw   d'10'
        xorwf   cups,w
        btfsc   STATUS,Z
        clrf    cups
        movlw   0x01
        movwf   PORTE
        SHOW    M_DONE,M_BLANK
        BEEP    d'150'
        WAITMS  d'150'
        BEEP    d'150'
        WAITMS  d'2000'
        return
cup_gone
        call    all_off
        movlw   0x04
        movwf   PORTE
        SHOW    M_CUPREM,M_STOPPED
        BEEP    d'500'
        WAITMS  d'1500'
        return

;---------------------- setup ----------------------
setup
        clrf    INTCON
        bsf     STATUS,RP0              ; bank 1
        movlw   0x0E
        movwf   ADCON1                  ; only AN0 analog
        movlw   0x1B
        movwf   TRISA                   ; RA2 and RA5 outputs
        movlw   0xFF
        movwf   TRISB
        clrf    TRISC
        clrf    TRISD
        clrf    TRISE
        movlw   0x82
        movwf   OPTION_REG              ; Timer0 1:8, INT0 on falling edge
        movlw   d'62'
        movwf   PR2                     ; PWM about 1 kHz
        movlw   0x01
        movwf   PIE2                    ; CCP2 interrupt on
        bcf     STATUS,RP0              ; bank 0
        clrf    PORTA
        clrf    PORTD
        clrf    PORTE
        movlw   0x11
        movwf   PORTC                   ; IN1 = RC0 = 1, IN3 = RC4 = 1
        movlw   d'131'
        movwf   TMR0                    ; 125 x 8 us = 1 ms
        movlw   0x06
        movwf   T2CON                   ; Timer2 on, prescaler 16
        clrf    CCP1CON
        movlw   0x01
        movwf   T1CON                   ; Timer1 on, 1 us per count
        call    gate_close
        clrf    servo_hi
        clrf    CCP2CON
        movlw   0xE8
        movwf   CCPR2L
        movlw   0x03
        movwf   CCPR2H                  ; first match after 1000 us
        clrf    TMR1H
        clrf    TMR1L
        clrf    PIR2
        movlw   0x02
        movwf   CCP2CON                 ; compare mode, toggle RC1 on match
        clrf    estop
        clrf    tick
        clrf    size_sel
        clrf    cups
        clrf    warn
        movlw   d'60'
        movwf   water_min               ; CALIBRATE: below this reading = tank empty
        movlw   0xF0
        movwf   INTCON                  ; GIE, PEIE, TMR0IE, INT0IE
        return

;---------------------- main ----------------------
main
        call    setup
        call    lcd_init
        movlw   0x01                    ; green LED = READY
        movwf   PORTE
        BEEP    d'100'
        SHOW    M_SMART,M_COME
        clrf    near_cnt
wp      movf    estop,f
        btfss   STATUS,Z
        call    emergency
        WAITMS  d'300'
        call    person_near
        xorlw   1
        btfss   STATUS,Z
        goto    wp_far
        incf    near_cnt,f
        goto    wp_chk
wp_far  clrf    near_cnt
wp_chk  movlw   2
        subwf   near_cnt,w
        btfss   STATUS,C
        goto    wp                      ; not seen twice in a row yet
        BEEP    d'100'
        SHOW    M_WELC,M_BLANK
        WAITMS  d'800'

loop    movf    estop,f
        btfss   STATUS,Z
        call    emergency
        call    water_low
        movwf   low_f
        movf    low_f,f
        btfsc   STATUS,Z
        goto    lw_ok
        movlw   0x04                    ; red LED
        movwf   PORTE
        goto    lw_x
lw_ok   movlw   0x01                    ; green LED
        movwf   PORTE
lw_x    incf    warn,f
        movlw   d'15'
        subwf   warn,w
        btfss   STATUS,C
        goto    nowarn
        clrf    warn
        movf    low_f,f
        btfsc   STATUS,Z
        goto    nowarn
        BEEP    d'300'                  ; buzzer rings: pouring is blocked
nowarn
        movlw   0x80                    ; line 1: Size:x  Cups:y
        call    lcd_cmd
        CH      'S'
        CH      'i'
        CH      'z'
        CH      'e'
        CH      ':'
        movlw   'S'
        movwf   t1
        movf    size_sel,w
        xorlw   1
        movlw   'M'
        btfsc   STATUS,Z
        movwf   t1
        movf    size_sel,w
        xorlw   2
        movlw   'L'
        btfsc   STATUS,Z
        movwf   t1
        movf    t1,w
        call    lcd_chr
        CH      ' '
        CH      ' '
        CH      'C'
        CH      'u'
        CH      'p'
        CH      's'
        CH      ':'
        movf    cups,w
        addlw   '0'
        call    lcd_chr
        CH      ' '
        CH      ' '
        movlw   0xC0                    ; line 2: status
        call    lcd_cmd
        movf    low_f,f
        btfss   STATUS,Z
        goto    st_low
        btfsc   PORTA,3
        goto    st_cup
        movlw   M_PRESS
        goto    st_go
st_low  movlw   M_LOW
        goto    st_go
st_cup  movlw   M_PLACE
st_go   call    puts16

        movlw   0x04                    ; CUP SIZE button
        call    pressed
        xorlw   1
        btfss   STATUS,Z
        goto    chk_start
        incf    size_sel,f
        movlw   3
        xorwf   size_sel,w
        btfsc   STATUS,Z
        clrf    size_sel
        BEEP    d'30'
chk_start
        movlw   0x02                    ; START button
        call    pressed
        xorlw   1
        btfss   STATUS,Z
        goto    loop
        movf    low_f,f
        btfsc   STATUS,Z
        goto    s_cup
        BEEP    d'500'                  ; not enough water
        goto    loop
s_cup   btfss   PORTA,3
        goto    s_go
        BEEP    d'200'                  ; no cup
        goto    loop
s_go    call    dispense
        movf    estop,f
        btfsc   STATUS,Z
        call    all_off
        movlw   0x01
        movwf   PORTE
        goto    loop

        END
