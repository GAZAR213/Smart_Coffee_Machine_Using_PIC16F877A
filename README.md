# Smart Coffee Serving Station

An automatic coffee serving station built on the **PIC16F877A**. It detects a person, lets them pick a cup size, checks for a cup and water, then opens the gate, pumps and stirs.

Final project for the Embedded Systems course (22442) at PSUT.

## Features

- Three cup sizes: small, medium and large, with pump times of 3, 5 and 7 seconds
- Self-test at power-up that names the failed sensor on the LCD
- Emergency stop and start buttons handled by interrupts
- Stops pouring if the cup is removed
- Refuses to pour with no cup or low water
- 16x2 LCD messages, status LEDs and buzzer

## How it works

1. **Self-test:** checks the ultrasonic and water sensors, then asks you to remove and place a cup to test the IR sensor. Fix any failure and press START to retest.
2. **Come closer:** waits for a person within about 60 cm.
3. **Select:** press CUP SIZE to change size, then START.
4. **Pour:** the servo opens the gate while the pump and stirrer run.
5. **Done:** the gate closes and the buzzer beeps.

E-STOP turns off the pump and stirrer and closes the gate. Release it, then press START to continue.

## Hardware

- PIC16F877A with a 4 MHz crystal and two 22 pF capacitors
- L298N motor driver (remove the 5V-EN, ENA and ENB jumpers)
- Submersible DC pump and DC stirrer motor
- SG90 servo
- HC-SR04 ultrasonic sensor, IR sensor and water level sensor
- 16x2 LCD (HD44780) and 10k contrast potentiometer
- Two LM7805 5 V regulator modules: one for logic, one for the servo
- 9 V DC regulated adapter (2 A or more, centre positive), DC jack and power switch
- Protection diode: 1N5401, or an MBR5200 Schottky
- START and CUP SIZE buttons, 4-pin E-STOP button, reset button
- Green, yellow, red and white LEDs, and an active buzzer
- Two breadboards: one main and one small power board

## Pin map

| PIC pin | Connected to |
|---|---|
| RA0 | Water sensor signal |
| RA1 | HC-SR04 ECHO |
| RA2 | HC-SR04 TRIG |
| RA3 | IR sensor output (low = cup present) |
| RA5 | Water sensor power |
| RB0 | E-STOP button (external interrupt) |
| RB2 | CUP SIZE button |
| RB4 | START button (port change interrupt) |
| RC0, RC3 | L298N IN1, IN2 (pump) |
| RC1 | Servo signal |
| RC2 | L298N ENA (pump PWM) |
| RC4, RC5 | L298N IN3, IN4 (stirrer) |
| RC6 | L298N ENB (stirrer) |
| RC7 | Buzzer |
| RD2, RD3 | LCD RS, E |
| RD4 to RD7 | LCD D4 to D7 |
| RE0, RE1, RE2 | Green (ready), yellow (busy), red (fault) LEDs |

The buttons need 10k pull-up resistors and are active low. Add a 10k pull-up on RA3 as well, so an unplugged IR sensor fails the self-test (it is not shown in the 3D guide).

## Build and program

1. Create a **mikroC PRO for PIC** project for the PIC16F877A at 4 MHz.
2. Add `code/Smart_Coffee_Final.c`.
3. Set the oscillator to XT, watchdog timer off and low-voltage programming off.
4. Build, then program the chip (we use an EasyPIC 7 board with mikroProg).

## Wiring guide

Download `docs/Breadboard_Guide_3D.html` and open it in a web browser. It has an interactive 3D view, build steps, a wire list and a parts list.

## Calibration

- **Water level:** the code treats readings below 60 (of 255) as empty. Adjust this to your sensor.
- **Pour time:** change `tenths[3]` (units of 0.1 s).
- **Servo positions:** 1000 us is closed and 2000 us is open.

## Safety

- Keep water away from the electronics.
- Check the adapter's polarity before connecting it, and keep the protection diode.
- Connect all grounds together.

## Status

The program logic was checked in a simulation on a computer. It has not yet been verified here by a mikroC build or on the hardware.

## Team

- Raghad Falayleh
- Jana Abu Saad
- Ghaith Azar
