
processor 18f4431

; PIC18F4331 Configuration Bit Settings

; Assembly source line config statements

; CONFIG1H
  CONFIG  OSC = IRCIO           ; Oscillator Selection bits (Internal oscillator block, CLKO function on RA6 and port function on RA7)
  CONFIG  FCMEN = ON            ; Fail-Safe Clock Monitor Enable bit (Fail-Safe Clock Monitor enabled)
  CONFIG  IESO = ON             ; Internal External Oscillator Switchover bit (Internal External Switchover mode enabled)

; CONFIG2L
  CONFIG  PWRTEN = OFF          ; Power-up Timer Enable bit (PWRT disabled)
  CONFIG  BOREN = ON            ; Brown-out Reset Enable bits (Brown-out Reset enabled)
; BORV = No Setting

; CONFIG2H
  CONFIG  WDTEN = OFF           ; Watchdog Timer Enable bit (WDT enabled)
  CONFIG  WDPS = 32768          ; Watchdog Timer Postscale Select bits (1:32768)
  CONFIG  WINEN = ON           ; Watchdog Timer Window Enable bit (WDT window disabled)

; CONFIG3L
  CONFIG  PWMPIN = OFF          ; PWM output pins Reset state control (PWM outputs disabled upon Reset (default))
  CONFIG  LPOL = HIGH           ; Low-Side Transistors Polarity (PWM0, 2, 4 and 6 are active-high)
  CONFIG  HPOL = HIGH           ; High-Side Transistors Polarity (PWM1, 3, 5 and 7 are active-high)
  CONFIG  T1OSCMX = ON          ; Timer1 Oscillator MUX (Low-power Timer1 operation when microcontroller is in Sleep mode)

; CONFIG3H
  CONFIG  FLTAMX = RC1          ; FLTA MUX bit (FLTA input is multiplexed with RC1)
  CONFIG  SSPMX = RC7           ; SSP I/O MUX bit (SCK/SCL clocks and SDA/SDI data are multiplexed with RC5 and RC4, respectively. SDO output is multiplexed with RC7.)
  CONFIG  PWM4MX = RB5          ; PWM4 MUX bit (PWM4 output is multiplexed with RB5)
  CONFIG  EXCLKMX = RC3         ; TMR0/T5CKI External clock MUX bit (TMR0/T5CKI external clock input is multiplexed with RC3)
  CONFIG  MCLRE = OFF            ; MCLR Pin Enable bit (Enabled)

; CONFIG4L
  CONFIG  STVREN = ON           ; Stack Full/Underflow Reset Enable bit (Stack full/underflow will cause Reset)
  CONFIG  LVP = OFF             ; Low-Voltage ICSP Enable bit (Low-voltage ICSP enabled)

; CONFIG5L
  CONFIG  CP0 = OFF             ; Code Protection bit (Block 0 (000200-000FFFh) not code-protected)
  CONFIG  CP1 = OFF             ; Code Protection bit (Block 1 (001000-001FFF) not code-protected)

; CONFIG5H
  CONFIG  CPB = OFF             ; Boot Block Code Protection bit (Boot Block (000000-0001FFh) not code-protected)
  CONFIG  CPD = OFF             ; Data EEPROM Code Protection bit (Data EEPROM not code-protected)

; CONFIG6L
  CONFIG  WRT0 = OFF            ; Write Protection bit (Block 0 (000200-000FFFh) not write-protected)
  CONFIG  WRT1 = OFF            ; Write Protection bit (Block 1 (001000-001FFF) not write-protected)

; CONFIG6H
  CONFIG  WRTC = OFF            ; Configuration Register Write Protection bit (Configuration registers (300000-3000FFh) not write-protected)
  CONFIG  WRTB = OFF            ; Boot Block Write Protection bit (Boot Block (000000-0001FFh) not write-protected)
  CONFIG  WRTD = OFF            ; Data EEPROM Write Protection bit (Data EEPROM not write-protected)

; CONFIG7L
  CONFIG  EBTR0 = OFF           ; Table Read Protection bit (Block 0 (000200-000FFFh) not protected from table reads executed in other blocks)
  CONFIG  EBTR1 = OFF           ; Table Read Protection bit (Block 1 (001000-001FFF) not protected from table reads executed in other blocks)

; CONFIG7H
  CONFIG  EBTRB = OFF           ; Boot Block Table Read Protection bit (Boot Block (000000-0001FFh) not protected from table reads executed in other blocks)


#include <xc.inc>
#include "subroutine.inc"

// ASCII characters
#define CHAR_a          97 
#define CHAR_b          98 
#define CHAR_c          99 
#define CHAR_d          100 
#define CHAR_e          101 
#define CHAR_f          102 
#define CHAR_g          103 
#define CHAR_h          104 
#define CHAR_i          105 
#define CHAR_j          106 
#define CHAR_k          107 
#define CHAR_l          108 
#define CHAR_m          109 
#define CHAR_n          110 
#define CHAR_o          111 
#define CHAR_p          112
#define CHAR_q          113
#define CHAR_r          114
#define CHAR_s          115
#define CHAR_t          116
#define CHAR_u          117
#define CHAR_v          118
#define CHAR_w          119
#define CHAR_x          120
#define CHAR_y          121
#define CHAR_z          122

#define CHAR_0          48
#define CHAR_1          49
#define CHAR_2          50
#define CHAR_3          51
#define CHAR_4          52
#define CHAR_5          53
#define CHAR_6          54
#define CHAR_7          55
#define CHAR_8          56
#define CHAR_9          57

#define CHAR_right_arrow 01111110B 
#define CHAR_left_arrow  01111111B 
#define CHAR_upper_arrow 01011110B
#define CHAR_2dots      58
#define CHAR_space      32
#define CHAR_slash      47

// LCD instructions
#define LCD_CLEAR            0b00000001          // replace all characters with ASCII 'space'
#define LCD_HOME             0b00000010          // return cursor to first position on first line
#define LCD_ENTRY_MODE       0b00000110          // shift cursor from left to right on read/write
#define LCD_DISPLAY_OFF      0b00001000          // turn display off
#define LCD_DISPLAY_ON       0b00001100          // display on, cursor off, don't blink character
#define LCD_FUNCTION_RESET   0b00110000          // reset the LCD
#define LCD_FUNCTIONSET_4BIT 0b00101000          // 4-bit data, 2-line display, 5 x 7 font
#define LCD_SETCURSOR        0b10000000          // set cursor position
#define LCD_SETCURSOR_LINE1  0b10000000          // set cursor position to line 1 = LCD_SETCURSOR | LCD_LINE_ONE
#define LCD_SETCURSOR_LINE2  0b11000000          // set cursor position to line 2 = LCD_SETCURSOR | LCD_LINE_TWO
#define LCD_COL9_ROW0        0b10001001
#define LCD_COL6_ROW1        0b11000110

// iteration waiting loop
#define COUNT1_6ms          0             // 768 cyles / µs
#define COUNT2_6ms          16            // 16 iterations for waiting loop = 16 * 768 µs * 0.5 = 6 ms
#define COUNT1_80us         50            // 160 cyles / µs * 0.5 µs / instruction = 80 µs
#define COUNT2_80us         1             // 1 iteration for waiting loop = 1 * 160 µs * 0.5 = 80 µs
#define COUNT1_200us        130           // 400 cyles / µs * 0.5 µs / instruction = 200 µs
#define COUNT2_200us        1             // 1 iteration for waiting loop = 1 * 400 µs * 0.5 = 200 µs

// duration delay
#define DELAY_200us          11001000B         // 200 µs delay
#define DELAY_80us           01010000B          // 80 µs delay
#define DELAY_6ms            00000110B          // 6 ms delay

// settings TIMER2
#define OSCCON_2MHZ          01110000B         // 8MHZ is chosen, so (Fosc/4) = 2 MHZ instruction cycle frequency
#define OSCCON_31kHz         00000000B         // 31 kHZ is chosen, so (Fosc/4) = 7.75 kHZ instruction cycle frequency
#define T2CON_1_2_OFF        00001000B         // 1:2 postscale, timer2 off, prescaler is 1
#define T2CON_1_2_ON         00001100B         // 1:2 postscale, timer2 on, prescaler is 1
#define T2CON_1_16_OFF       01111000B         // 1:16 postscale, timer2 off, prescaler is 1
#define T2CON_1_16_ON        01111100B         // 1:16 postscale, timer2 on, prescaler is 1

// LCD pins
#define PIN_RS               2          // RD2
#define PIN_E                3          // RD3
#define PIN_D4               4          // RA4
#define PIN_D5               5          // RA5
#define PIN_D6               6          // RA6
#define PIN_D7               7          // RA7

// PIC pins
#define PIN_LED_GREEN         0          // RD0
#define PIN_LED_BLUE          1          // RD1

// array
#define ARRAY_SIZE1           13                // "obstacle" + ":" + "?"
#define ARRAY_LENGTH1         ARRAY_SIZE1 - 2
#define ARRAY_END1            ARRAY_SIZE1 - 1
#define ARRAY_SIZE2           8                 // "state" + ":" + ""
#define ARRAY_LENGTH2         ARRAY_SIZE2 - 2  
#define ARRAY_END2            ARRAY_SIZE2 - 1  
#define ARRAY_SIZE            ARRAY_SIZE1 + ARRAY_SIZE2 
#define ARRAY_LENGTH          ARRAY_SIZE - 2

  
/*%%%%%%%%%%%%%%%%
*    RAM Variables
*%%%%%%%%%%%%%%%%%%*/

#define USE_ACCESS_BANK 0
PSECT udata_acs 
/*%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
*    UltraSound Sensor RAM Variables
*%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%*/


ultra_sound_flags: DS 1
control_flags: DS 1 
;alter_sensors : used so we know to which sensor we should send the TRIG (0001 for sensor 1, 0010 for sensor 2 etc)
alter_sensors: DS 1

; Timer End for the different sensors. Used to measure time ECHO was High
ECHO_TIME_1:
    ECHO_TIME_L: DS 1
    ECHO_TIME_H: DS 1
ECHO_TIME_2:
    ECHO_TIME_2_L: DS 1
    ECHO_TIME_2_H: DS 1
ECHO_TIME_3:
    ECHO_TIME_3_L: DS 1
    ECHO_TIME_3_H: DS 1

;Hardcode values for 10cm
val10cm:
    val10cmL: DS 1
    val10cmH: DS 1
DistL: DS 1
DistH: DS 1


/*%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
*   FSM Sensor RAM Variables
*%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%*/   
; Variable for the State Machine
	  ; States		   ; Transition
; | X | EVALUATE_STATE | Forward | Left | Right | Obstacle at Right | Obstacle at front | Obstacle at Left
  #define SENSOR_LEFT_OBSTACLE 0
  #define SENSOR_FRONT_OBSTACLE 1
  #define SENSOR_RIGHT_OBSTACLE 2
  #define STATE_FORWARD 5
  #define STATE_LEFT 4
  #define STATE_RIGHT 3
  #define EVALUATE_STATE 6
  #define NO_STATE 0b11000111
  #define WRITE_STATE_FORWARD 0b00100000
  #define WRITE_STATE_LEFT 0b00010000
  #define WRITE_STATE_RIGHT 0b00001000

/*%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
*           Ultra sound
*%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%*/   

  #define TRIG_FLAG 0
  #define WAITING_FLAG 1
  #define OVERFLOW_FLAG 2
  #define ECHO_POLARITY_FLAG 3
  #define SEN1_DATA_READY_FLAG 4
  #define SEN2_DATA_READY_FLAG 5
  #define SEN3_DATA_READY_FLAG 6
  #define TenMicroSeconds 00010100B
  #define DIST_MIN_L 10101000B
  #define DIST_MIN_H 00001001B


/*%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
*        Interrupts & Timers
*%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%*/

  #define TMR5_INT_FLAG 0
  #define TMR0_INT_FLAG 2
  #define EXT0_INT_FLAG 1
  #define EXT0_POLARITY_BIT 6
  #define EXT1_INT_FLAG 0
  #define EXT2_INT_FLAG 1
  #define TMR5_ENABLE 0
  #define RB_INT_FLAG 0

/*%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
*            Control
*%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%*/  

  #define LEFT_WHEEL_FLAG 0
  #define RIGHT_WHEEL_FLAG 1
  #define ROTATE_SPEED_L 01110000B
  #define ROTATE_SPEED_H 00000010B
  #define TIME_REFERENCE_L 10100010B
  #define TIME_REFERENCE_H 00000000B

state: DS 1

/*%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
*   Control RAM Variables
*%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%*/  

slot_count_left: DS 1
slot_count_right: DS 1

time_ref: 
  time_refH: DS 1
  time_refL: DS 1

SpeedLeft: 
  SpeedLeftH: DS 1
  SpeedLeftL: DS 1

SpeedRight:
    SpeedRightL: DS 1
    SpeedRightH: DS 1

Timer1Start:
    Timer1StartL: DS 1
    Timer1StartH: DS 1

Timer2Start:
    Timer2StartL: DS 1
    Timer2StartH: DS 1

error_term:
  error_termH: DS 1
  error_termL: DS 1

old_err_left:
  old_err_leftH: DS 1
  old_err_leftL: DS 1
  
old_err_right:
    old_err_rightL: DS 1
    old_err_rightH: DS 1

Kp_num:
  Kp_numH: DS 1
  Kp_numL: DS 1
Ki_num:
  Ki_numL: DS 1
  Ki_numH: DS 1
P_term:
  P_termH: DS 1
  P_termL: DS 1
I_term:
  I_termH: DS 1
  I_termL: DS 1

DC_Left:
  DC_LeftH: DS 1
  DC_LeftL: DS 1   
DC_Right:
  DC_RightH: DS 1
  DC_RightL: DS 1

DC_min: 
    DC_minL: DS 1
    DC_minH: DS 1

result:
  result3: DS 1
  result2: DS 1
  result1: DS 1
  result0: DS 1

temp_res:
    temp_resL: DS 1
    temp_resH: DS 1 



// LCD variables
byte_write : DS 1
wait_flag : DS 1
init_flag : DS 1
count1 : DS 1
count2 : DS 1
string : DS ARRAY_SIZE
string_index : DS 1
step_index : DS 1
set_cursor_col9_row0 : DS 1
set_cursor_col6_row1 : DS 1
state_f_print : DS 1
state_r_print : DS 1
state_l_print : DS 1
state_b_print : DS 1
obstacle_fs_print : DS 1
obstacle_ls_print : DS 1
obstacle_rs_print : DS 1
obstacle_x_print : DS 1

PSECT rst_vec, abs, class = CODE, delta=2
ORG 0x00h
    goto    initialisation
    
PSECT isr_vec, class = CODE, delta = 2
ORG 0x08h 
    
    goto Interrupt_routine

    
;TRIG LEFT = RE 0, RB5
;TRIG FRONT = RE 1, INT 0
;TRIG RIGHT = RE 2, RB4 

/************************
*   Interrupt Routine
*************************/
PSECT code
 Interrupt_routine:
 /* ---------------------------
  *  LCD management
  * ---------------------------
  */
  btfsc PIR1, 1, 0
  goto lcd_interrupt
  
;----------------------------
; UltraSound sensor Managment
;----------------------------
  btfsc PIR3, TMR5_INT_FLAG  ;bit 0 is interrupt flag for timer 5
  goto TRIG_routine

  btfsc INTCON, EXT0_INT_FLAG
  goto EXT_INT
  
  
  btfsc INTCON, 0 ;Int on change
  goto RB_INT
;----------------------------
;  Control Managment
;----------------------------    
  btfsc INTCON3, EXT2_INT_FLAG
  goto left
  
  btfsc INTCON3, EXT1_INT_FLAG
  goto right
  
  btfsc INTCON, TMR0_INT_FLAG ;TMR0 overflow
  goto TMR0_overf

  retfie 1

/*******************************
###################################################################################################################################

  UltraSound Interrupt Routine

  TRIG_routine : 
      Set of routines used to send the Triggers to the sensors.
  
  SEND_TRIG:
      Routine to start Sending the TRIG. Sets the Timer to generate interrupt in around 10 microseconds.

  STOP_TRIG :
      Routine to pull down the previously raised TRIG. Rotates to the next sensor through alter_sensor.
      Sets the Timer on again in case ECHO doesn't come / is perturbed, so that we can go on to the next sensor and not 
      wait indefinitely fo the ECHO.

###################################################################################################################################
********************************/
  TRIG_routine:
      
    bcf PIR3, TMR5_INT_FLAG
      
    btfsc ultra_sound_flags, WAITING_FLAG, USE_ACCESS_BANK
    goto overflow_happened
      
    btfsc ultra_sound_flags, TRIG_FLAG, USE_ACCESS_BANK
    goto STOP_TRIG
      
      
  SEND_TRIG:

    ;Change the period of TIM5 to 10 micro seconds, the time TRIG needs to be HIGH
	  bsf ultra_sound_flags, TRIG_FLAG, USE_ACCESS_BANK

    ;we need to keep it on for around 10 micro seconds, knowing that timer increments every 0.5 micro seconds, so we put 20 
	  movlw TenMicroSeconds
    movwf PR5L
    clrf PR5H
    
    ;TRIG current sensor
    movff alter_sensors, LATE	
    

    bsf T5CON, TMR5_ENABLE

    retfie 1


  STOP_TRIG:

    ;Pull down TRIG
    clrf LATE
    bcf ultra_sound_flags, TRIG_FLAG, USE_ACCESS_BANK

    setf PR5L
    setf PR5H

    bsf T5CON, TMR5_ENABLE

    ;We lack a logical shift on this PIC, therefore we will use Rotate Left Through Carry Flag operation
    ;We set the Carry flag in the STATUS register to 0.
    bcf STATUS, 0 
    RLCF alter_sensors, 1, USE_ACCESS_BANK

    ;Check if we have rotated through all the sensors
    movlw 00001000B 
    CPFSEQ alter_sensors, USE_ACCESS_BANK
    retfie 1

    ;Here, alter_sensors = 1000b, that means we rotated over all the 3 sensors and have to go back to the first one
    ;revert back to sensor 1
    movlw 00000001B
    movwf alter_sensors, USE_ACCESS_BANK
    
    retfie 1

  
   
  /************************
  ###################################################################################################################################
  
  EXT_INT:
      Routines to measure the time ECHO was high.

  START_COUNT:
      We enter this routine when ECHO goes HIGH from LOW. 
      Clears timer to then turn it on again to start measuring.
  
  STOP_COUNT:
      We enter this routine when ECHO goes from HIGH to LOW.
      Saves current value of timer in ECHO_TIME variable. This is the time the ECHO was high and represents the distance
      Set the flag signaling that new data is ready to be used.

      Also checks if there was an overflow during the waiting time after START_COUNT. In that case we branch to another section.

  ###################################################################################################################################
  *************************/ 
  EXT_INT:
    
    ;Clear flag, then check which polarity caused it. If polarity flag = 1, that means a Rising edge caused the
    ;interrupt, therefore the ECHO just started --> START_COUNT. In the other case, the ECHO just finished --> STOP_COUNT
    bcf INTCON, EXT0_INT_FLAG
    btfss INTCON2, EXT0_POLARITY_BIT
    goto STOP_COUNT
    
  START_COUNT:
    
    ;Clear Timer before turning it on again.
    bcf T5CON, TMR5_ENABLE    
    clrf TMR5L
    clrf TMR5H
    clrf TMR5L
        

    btg INTCON2, EXT0_POLARITY_BIT
    bsf ultra_sound_flags, WAITING_FLAG, USE_ACCESS_BANK
    
    bsf T5CON, TMR5_ENABLE
    
    retfie 1
    
  STOP_COUNT:
    	
    btg INTCON2, EXT0_POLARITY_BIT
    
    btfsc ultra_sound_flags, OVERFLOW_FLAG, USE_ACCESS_BANK
    goto OVER_COUNT
    
    ;Record time ECHO was high.
    movff TMR5L, ECHO_TIME_L
    movff TMR5H, ECHO_TIME_H
    
    bsf ultra_sound_flags, SEN1_DATA_READY_FLAG, USE_ACCESS_BANK
    bcf ultra_sound_flags, WAITING_FLAG, USE_ACCESS_BANK
    
    retfie 1
     
  
  /************************
  ##################################################################################################################################
  
  OVER_COUNTS & overflow_happened:
      Routines handling the case where the time ECHO is high exceeds the limit of our timer. 
      In that case we put a relatively high value in ECHO_TIME variable and move on to the next sensor.

  ###################################################################################################################################
  *************************/

  OVER_COUNT:
  
    bcf ultra_sound_flags, WAITING_FLAG, USE_ACCESS_BANK
    bcf ultra_sound_flags, OVERFLOW_FLAG, USE_ACCESS_BANK
   
    ;Overflow happened before ECHO was raised down --> Exceeded timer max value.
    ;We treat this case by putting a relatively high value in the ECHO_TIME
    movlw 00001111B 
    movwf ECHO_TIME_H, USE_ACCESS_BANK
    movwf ECHO_TIME_L, USE_ACCESS_BANK
   
    goto SEND_TRIG
   
  OVER_COUNT_RB:

    bcf ultra_sound_flags, WAITING_FLAG, USE_ACCESS_BANK
    bcf ultra_sound_flags, OVERFLOW_FLAG, USE_ACCESS_BANK
    
    movlw 00001111B
    
    ;Check if it's either sensor 2 or 3.
    btfss alter_sensors, 0, USE_ACCESS_BANK
    goto over_sen3
    
    movwf ECHO_TIME_2_L, USE_ACCESS_BANK
    movwf ECHO_TIME_2_H, USE_ACCESS_BANK
    
    goto SEND_TRIG 
    
  over_sen3:

    movwf ECHO_TIME_3_L, USE_ACCESS_BANK
    movwf ECHO_TIME_3_H, USE_ACCESS_BANK
    
    goto SEND_TRIG
    
  overflow_happened:
    
    bcf ultra_sound_flags, WAITING_FLAG, USE_ACCESS_BANK
    bsf ultra_sound_flags, OVERFLOW_FLAG, USE_ACCESS_BANK

    retfie 1

  /************************
  ##################################################################################################################################
  
  Interrupt on change:
      Analogous to EXT routine but handling sensor 2 and 3 in this case. Since it's interrupt on change, we need to keep track of 
      which sensor generated the interrupt and through which polarity. We do this with alter_sensor and ECHO_POLARITY_FLAG respectively.


  ###################################################################################################################################
  *************************/

  RB_INT:
    
   	;Operations needed to clear the port on change interrupt flag
    ADDWF PORTB, 0 ; need to read portb
    NOP ;need a nop instruction after
    bcf INTCON, RB_INT_FLAG ;finally clear
       
    btfsc ultra_sound_flags, ECHO_POLARITY_FLAG, USE_ACCESS_BANK
    goto stop_count_rb

  start_count_rb:
	

    bcf T5CON, TMR5_ENABLE

    clrf TMR5L
    clrf TMR5H
    clrf TMR5L

    bsf ultra_sound_flags, ECHO_POLARITY_FLAG, USE_ACCESS_BANK

    bsf ultra_sound_flags, WAITING_FLAG, USE_ACCESS_BANK
    bsf T5CON, TMR5_ENABLE

    retfie 1

  stop_count_rb:
	
    bcf ultra_sound_flags, ECHO_POLARITY_FLAG, USE_ACCESS_BANK
    
    btfsc ultra_sound_flags, OVERFLOW_FLAG, USE_ACCESS_BANK
    goto OVER_COUNT_RB

    bcf ultra_sound_flags, WAITING_FLAG, USE_ACCESS_BANK

    ;Check to which sensor we send the TRIG -> Which sensor caused the ECHO.
    btfss alter_sensors, 0, USE_ACCESS_BANK
    goto sen3

  sen2:

    bsf ultra_sound_flags, SEN2_DATA_READY_FLAG, USE_ACCESS_BANK

    movff TMR5L, ECHO_TIME_2_L
    movff TMR5H, ECHO_TIME_2_H

    retfie 1

    
  sen3:

    bsf ultra_sound_flags, SEN3_DATA_READY_FLAG, USE_ACCESS_BANK

    movff TMR5L, ECHO_TIME_3_L
    movff TMR5H, ECHO_TIME_3_H

    retfie 1


/************************
##################################################################################################################################
  
  Control interrupt routines.

  left & right :
      Routines used to measure the speed of the robot. This is done by measuring the time it takes for 2 slots of 
      the wheel to pass through the speed encoder. We only start measuring once one slot passes, which explains the comparison between 1 and 
      slot_count and later 3 (1 + 2 slots = 3).

      Once 2 slots have passed, record the time in the "Speed" variable and set flag to signal that new measurements are available for the control loop. 

  TMR0_overflow :
      We use the Timer0 to measure said time. TMR0 is configured with 256 prescale, and considering it is a 16 bit timer, its period is around 8 sec.
      Considering how infrequent overflows are, instead of handling the case where an overflow happens when we are still measuring the time, we 
      simply reset everything. 

###################################################################################################################################
*************************/

  left:
    bcf INTCON3, EXT2_INT_FLAG, 0
    INCF slot_count_left, 1, USE_ACCESS_BANK

    movlw 1 
    CPFSEQ slot_count_left, USE_ACCESS_BANK
    goto left_counting

    movf TMR0L, 0
    movwf Timer1StartL, USE_ACCESS_BANK
    movf TMR0L, 0
    movf TMR0H, 0 ; MUST be preceded by a read of TMR0L
    movwf Timer1StartH, USE_ACCESS_BANK
    
    retfie 1

  left_counting:
    movlw 3
    CPFSEQ slot_count_left, USE_ACCESS_BANK
    retfie ;On suppose qu'on a assez de temps pour executer la boucle de controle dans le temps entre 2 slots 
    

    sub16f TMR0, Timer1Start, SpeedLeft
    clrf slot_count_left, USE_ACCESS_BANK
    bsf control_flags, LEFT_WHEEL_FLAG, USE_ACCESS_BANK
	
    retfie 1


  right:

    
    bcf INTCON3, EXT1_INT_FLAG
    INCF slot_count_right, 1, USE_ACCESS_BANK

    movlw 1 
    CPFSEQ slot_count_right, USE_ACCESS_BANK
    goto right_counting

    movf TMR0L, 0
    movwf Timer2StartL, USE_ACCESS_BANK
    movf TMR0L, 0
    movf TMR0H, 0 ; MUST be preceded by a read of TMR0L
    movwf Timer2StartH, USE_ACCESS_BANK	
    
    retfie 1
	
  right_counting:

    movlw 3
    CPFSEQ slot_count_right, USE_ACCESS_BANK
    retfie ;On suppose qu'on a assez de temps pr executer la boucle de controle dans le temps entre 2 slots 

    sub16f TMR0, Timer2Start, SpeedRight
    clrf slot_count_right, USE_ACCESS_BANK

    bsf control_flags, RIGHT_WHEEL_FLAG, USE_ACCESS_BANK
    retfie 1

  TMR0_overf:

    ;Happens every 8 second, reset everything.
    bcf INTCON, TMR0_INT_FLAG

    clrf slot_count_left, USE_ACCESS_BANK
    clrf slot_count_right, USE_ACCESS_BANK
    bcf control_flags, LEFT_WHEEL_FLAG, USE_ACCESS_BANK
    bcf control_flags, RIGHT_WHEEL_FLAG, USE_ACCESS_BANK
   
    
    retfie 1

  lcd_interrupt:
    bcf PIR1, 1
    bsf wait_flag, 0, USE_ACCESS_BANK

    retfie 1


/*
*-------------
*   MAIN CODE
*-------------
*/

PSECT code
 
initialisation:

    // ------ PIN MODE CONFIGURATION ------

    // LED : RD0 OUTPUT, RD1 OUTPUT
    bcf TRISD, PIN_LED_GREEN
    bcf TRISD, PIN_LED_BLUE

    // RS : RD2 OUTPUT
    banksel TRISD
    bcf TRISD, PIN_RS
    
    // E  : RD3 OUTPUT
    banksel TRISD
    bcf TRISD, PIN_E
    
    // D4 : RA4 OUTPUT
    banksel TRISA
    bcf TRISA, PIN_D4
    
    // D5 : RA5 OUTPUT
    banksel TRISA
    bcf TRISA, PIN_D5
    
    // D6 : RA6 OUTPUT
    banksel TRISA
    bcf TRISA, PIN_D6
    
    // D7 : RA7 OUTPUT
    banksel TRISA
    bcf TRISA, PIN_D7

    
    clrf TRISB
    clrf LATB
    clrf state, USE_ACCESS_BANK
     
    bsf TRISB, 4 ;RB4 & RB5 will be inputs (ECHO); int on change
    bsf TRISB, 5
 
    ;we will use RE0/RE1/RE2 as outputs for the TRIGs for the different sensors
    
    bcf TRISE, 0
    bcf TRISE, 1
    bcf TRISE, 2

    clrf LATC
   
    bcf TRISC, 0
    bcf TRISC, 1
    bcf TRISC, 2
    bsf TRISC, 3
    ; External Interrupt
    bsf TRISC, 4
    bsf TRISC, 5
    ; Set motor rotation direction
    bcf TRISD, 4
    bcf TRISD, 5
    bcf TRISD, 6
    bcf TRISD, 7
    ; Debugging Led
    bcf TRISD, 0
    bcf TRISD, 1
    ; Left Motor
    bsf LATD, 4
    bcf LATD, 5
    ; right motor
    bsf LATD, 6
    bcf LATD, 7

  /*++++++++++++++++++++++++++++
      LCD Variables 
  *+++++++++++++++++++++++++++++*/

    movlw LCD_COL9_ROW0
    movwf set_cursor_col9_row0, USE_ACCESS_BANK

    movlw LCD_COL6_ROW1
    movwf set_cursor_col6_row1, USE_ACCESS_BANK

    movlw CHAR_upper_arrow
    movwf obstacle_fs_print, USE_ACCESS_BANK

    movlw CHAR_right_arrow
    movwf obstacle_rs_print, USE_ACCESS_BANK

    movlw CHAR_left_arrow
    movwf obstacle_ls_print, USE_ACCESS_BANK
    
    movlw CHAR_x
    movwf obstacle_x_print, USE_ACCESS_BANK

    movlw CHAR_f
    movwf state_f_print, USE_ACCESS_BANK

    movlw CHAR_l
    movwf state_l_print, USE_ACCESS_BANK

    movlw CHAR_r
    movwf state_r_print, USE_ACCESS_BANK
    
    movlw CHAR_b
    movwf state_b_print, USE_ACCESS_BANK

    clrf string_index, USE_ACCESS_BANK
    clrf step_index, USE_ACCESS_BANK

  /*++++++++++++++++++++++++++++
      UltraSound Variables 
  *+++++++++++++++++++++++++++++*/

    clrf ultra_sound_flags, USE_ACCESS_BANK
    clrf control_flags, USE_ACCESS_BANK

    clrf LATE
    
    clrf ECHO_TIME_H, USE_ACCESS_BANK
    clrf ECHO_TIME_L, USE_ACCESS_BANK
    
    clrf ECHO_TIME_2_H, USE_ACCESS_BANK
    clrf ECHO_TIME_2_L , USE_ACCESS_BANK
    
    clrf ECHO_TIME_3_H, USE_ACCESS_BANK
    clrf ECHO_TIME_3_L, USE_ACCESS_BANK

    
    movlw 00000001B
    movwf alter_sensors, USE_ACCESS_BANK
  
   ; movlw 01000100B  
    movlw DIST_MIN_L
    movwf val10cmL, USE_ACCESS_BANK
   ; movlw 00000010B 
    movlw DIST_MIN_H
    movwf val10cmH, USE_ACCESS_BANK

    clrf DistL, USE_ACCESS_BANK
    clrf DistH, USE_ACCESS_BANK
  /*++++++++++++++++++++++++++++
    Control Variables 
  *+++++++++++++++++++++++++++++*/
    ;set time_ref to 
    movlw TIME_REFERENCE_H
    movwf time_refH, USE_ACCESS_BANK
    movlw TIME_REFERENCE_L
    movwf time_refL, USE_ACCESS_BANK
    
    ;set a value to Kp_num
    movlw 0x00
    movwf Kp_numH, USE_ACCESS_BANK
    movlw 8;2
    movwf Kp_numL, USE_ACCESS_BANK

    clrf Ki_numH, USE_ACCESS_BANK
    movlw 4
    movwf Ki_numL, USE_ACCESS_BANK
    
    clrf old_err_leftH, USE_ACCESS_BANK
    clrf old_err_leftL, USE_ACCESS_BANK

    clrf old_err_rightH, USE_ACCESS_BANK
    clrf old_err_rightL, USE_ACCESS_BANK

    clrf Timer1StartH, USE_ACCESS_BANK
    clrf Timer1StartL, USE_ACCESS_BANK

    clrf Timer2StartH, USE_ACCESS_BANK
    clrf Timer2StartL, USE_ACCESS_BANK

    clrf SpeedLeft, USE_ACCESS_BANK
    clrf SpeedRight, USE_ACCESS_BANK
    

    ;set a value to DS
    movlw 00000000B
    movwf DC_LeftL, USE_ACCESS_BANK
    movlw 00000011B
    movwf DC_LeftH, USE_ACCESS_BANK
    
    movlw 00000000B
    movwf DC_RightL, USE_ACCESS_BANK
    movlw 00000011B
    movwf DC_RightH, USE_ACCESS_BANK
    
    
    movlw 250 
    movwf DC_minL, USE_ACCESS_BANK
    movlw 00000001B
    movwf DC_minH, USE_ACCESS_BANK
    ;DC_min is the minimum duty cycle to have 2.7 V, which is minimum voltage at which wheels start running. 

    
    clrf slot_count_left, USE_ACCESS_BANK
    clrf slot_count_right, USE_ACCESS_BANK

/*++++++++++++++++++++++++++++
    CONGIGURATION
*+++++++++++++++++++++++++++++*/
  
    banksel OSCCON 
    movlw 01110000B ;8MHZ is chosen, so Fosc/4 = 2 MHZ instruction cycle
    IORWF OSCCON, 1 
    
   ;Period match register for Timer 5. 
    movlw 11111111B
    movwf PR5L

    movlw 11111111B
    movwf PR5H
   

    movlw 00000001B
    movwf PIE3
    
    ;Enable Timer 5, prescale = 1:1, internal clock ; Single shot mode is selected so that timer stops counting in interrupt routine (important for timing constraints)
    movlw 01100001B 
    movwf T5CON

    movlw 01110000B ;interrupt on rising edge
    movwf INTCON2
   
    movlw 00011000B
    movwf INTCON3  ;selects high priority for INT1 and INT2 external interrupt and enables int1 and int2
   
    ; we set Global interrupt bit and Peripheral Enable interrupt bits in the interrupt config to activate interrupts (we first put it in W then in INTCON). We also activate external interrupt INT0
    movlw 11111000B 
    movwf INTCON

    // ------  LCD INTERRUPT CONFIGURATION ------
    // TIMER2 Period Register, set desired period (in T2CON frequency so 1µs counter, see line 316)
    movlw DELAY_80us 
    movwf PR2

    // initailize Timer2 (p5 timer2.pdf)
    clrf   T2CON         // Stop Timer2, Prescaler = 1:1, Postscaler = 1:1 
    clrf   TMR2          // Clear Timer2 register 

    bsf PIE1, 1
 
    
    // 1:2 postscale, timer2 off, prescaler is 1    
    movlw  T2CON_1_2_OFF    // final frequency = (Fosc/4) / 2 = 1 MHZ -> 1 µs counter
    movwf  T2CON            //   Timer2 is off
    bsf    T2CON, 2         // Timer2 starts to increment 

    // -------------------------------------


    movlw 10000111B; enables timer0 and selects maximal value for prescaler
    movwf T0CON
   
    ;Max period o; this will give us a period of 2 millisen 12 bits (4096) cond. Counter is incremented at Fosc/4
    movlw 11111111B
    movwf PTPERL

    movlw 00000000B
    movwf PTPERH
  
    movlw 00000000B
    movwf PTCON0
    ;free running mode
    
    movlw 10000000B
    movwf PTCON1 

    ; PWM1 and PWM3 
    movlw 01101111B
    ; bits <3, 0> choose complementary vs Independent mode, we chose all independent (all 1's)
    movwf PWMCON0
    ; OKEY
    movlw 00001001B
    movwf PWMCON1
    ;To disable Fault IO so that RD4 is a GPIO (they share same pin)
    bcf FLTCONFIG, 0
    bcf FLTCONFIG, 4
    bcf FLTCONFIG, 7

    // 1:2 postscale, timer2 off, prescaler is 1    
    movlw  T2CON_1_2_OFF    // final frequency = (Fosc/4) / 2 = 1 MHZ -> 1 µs counter
    movwf  T2CON         //   Timer2 is off
    bsf    T2CON, 2      // Timer2 starts to increment 

    //------ LCD INITIALIZATION ------

    call lcd_init

    bsf init_flag, 0, USE_ACCESS_BANK

    call lcd_LED_low

    // ----- STRING INITIALIZATION -----

    call fill_string

    // ----- INDEX INITIALIZATION -----

    movlw 0x00
    movwf string_index, USE_ACCESS_BANK

    // ----- READ STRING -----

    // need load start of string in FSR0 to call lcd_write_char_string 
    lfsr 0, string	           // FSR point to the start of the string

    call print_base

    // ------ MAIN LOOP ------

    // enable timer2
    // 1:2 postscale, timer2 ON, prescaler is 1
    movlw   T2CON_1_2_ON  // final frequency = (Fosc/4) / 2 = 1 MHZ -> 1 µs counter
    movwf   T2CON
    bsf PIE1, 1

    CALL forward
   
    goto main_loop
    
/*---------------------
*    Control DC Motors
*---------------------*/
forward:

  ; Left Motor
  bsf LATD, 4
  bcf LATD, 5
  ; right motor
  bsf LATD, 6
  bcf LATD, 7
  
  ;Initial values to start the Robot, before any measurements have been done to be able to control.
  movlw 11100000B
  movwf PDC0L
  movlw 00000011B
  movwf PDC0H

  movlw 11100000B
  movwf PDC1L
  movlw 00000011B
  movwf PDC1H
    
  RETURN
; Forward with control !
forwardControl:
    
    ; Left Motor
  bsf LATD, 4
  bcf LATD, 5
  ; right motor
  bsf LATD, 6
  bcf LATD, 7

  mov16ff DC_Left, PDC1 
  mov16ff DC_Right, PDC0
  
  RETURN
rotate_right:
   
  ; Left Motor
  bsf LATD, 4 
  bcf LATD, 5
  ; right motor
  bcf LATD, 6
  bsf LATD, 7
    
  movlw ROTATE_SPEED_L
  movwf DC_LeftL, USE_ACCESS_BANK
  movwf DC_RightL, USE_ACCESS_BANK

  movlw ROTATE_SPEED_H
  movwf DC_LeftH, USE_ACCESS_BANK
  movwf DC_RightH, USE_ACCESS_BANK


  mov16ff DC_Left, PDC1
  mov16ff DC_Right, PDC0  

  RETURN 
rotate_left:

; Left Motor
  bcf LATD, 4
  bsf LATD, 5
; right motor
  bsf LATD, 6
  bcf LATD, 7
    
  movlw ROTATE_SPEED_L
  movwf DC_LeftL, USE_ACCESS_BANK
  movwf DC_RightL, USE_ACCESS_BANK

  movlw ROTATE_SPEED_H
  movwf DC_LeftH, USE_ACCESS_BANK
  movwf DC_RightH, USE_ACCESS_BANK
  


  mov16ff DC_Left, PDC1
  mov16ff DC_Right, PDC0  
  
  RETURN 
    
stop:
  movlw 0
  movwf PDC0L
  movwf PDC0H
  movwf PDC1L
  movwf PDC1H
  RETURN
/*******************************
*    Round-Robin Architecture
********************************/
  
main_loop:

 
/*----------------------------
*   Check Echo of Ultra Sound
*-----------------------------*/
    bcf state, EVALUATE_STATE, USE_ACCESS_BANK
    
    btfsc ultra_sound_flags, SEN1_DATA_READY_FLAG, USE_ACCESS_BANK
    CALL calc_dist

    btfsc ultra_sound_flags, SEN2_DATA_READY_FLAG, USE_ACCESS_BANK
    CALL calc_dist2   
 
    btfsc ultra_sound_flags, SEN3_DATA_READY_FLAG, USE_ACCESS_BANK
    CALL calc_dist3 
   
    btfsc state, EVALUATE_STATE, USE_ACCESS_BANK
    CALL state_transition
    
    btfsc wait_flag, 0, USE_ACCESS_BANK
    call print_lcd

    ; Enable control only if going forward, otherwise it is OFF
    btfsc state, STATE_FORWARD, USE_ACCESS_BANK
    goto with_control

    ; No control !
    CALL disable_control


    goto main_loop

with_control:
    CALL enable_control
    
    btfsc control_flags, LEFT_WHEEL_FLAG, USE_ACCESS_BANK
    CALL PI_control_left

    btfsc control_flags, RIGHT_WHEEL_FLAG, USE_ACCESS_BANK
    CALL PI_control_right



    goto main_loop

/*--------------------------------------------
*   Finite State Machine to control DC motors
*---------------------------------------------*/
  
    state_transition:
   ; bsf LATD, 1, 0
    ; RESET STATE
    movlw NO_STATE
    ANDWF state, 1 , USE_ACCESS_BANK
   ; ++++ Definition of states ++++++

    movlw WRITE_STATE_FORWARD
    
      ; If Front sensor detecs something -> Go left whatever other sensors
    btfsc state, SENSOR_FRONT_OBSTACLE, USE_ACCESS_BANK 
    movlw WRITE_STATE_RIGHT
      ; If Right sensor detects something -> Go left
    btfsc state, SENSOR_RIGHT_OBSTACLE, USE_ACCESS_BANK
    movlw WRITE_STATE_LEFT  
   ; If only sensor LEFT triggers an obstacle -> Go right
    btfsc state, SENSOR_LEFT_OBSTACLE, USE_ACCESS_BANK
    movlw WRITE_STATE_RIGHT

    ; finally write state
    IORWF state, 1 , USE_ACCESS_BANK
    
    btfsc state, STATE_LEFT, USE_ACCESS_BANK
    CALL rotate_left
    
    btfsc state, STATE_RIGHT, USE_ACCESS_BANK
    CALL rotate_right
    
    btfsc state, STATE_FORWARD, USE_ACCESS_BANK
    CALL forwardControl
   ; -> Previously, without control : CALL forward
   
    
    RETURN

/*--------------------------------
*   Check if obstacle Computation
*---------------------------------*/
   /*++++++++++++++++++++
    * Front Ultra Sensor
    *+++++++++++++++++++*/
    calc_dist:

    BSF state, EVALUATE_STATE, USE_ACCESS_BANK
    
    bcf ultra_sound_flags, SEN1_DATA_READY_FLAG, USE_ACCESS_BANK
    
    ;Disable interrutps before handling sensitive variables
    bcf INTCON, 7
    sub16f ECHO_TIME_, val10cm, Dist
    bsf INTCON, 7
   
    BNC less_10
    
   
    bcf state, SENSOR_FRONT_OBSTACLE, USE_ACCESS_BANK
   
    RETURN

    less_10:
    
  
 
    bsf state, SENSOR_FRONT_OBSTACLE, USE_ACCESS_BANK
 
    RETURN
   /*++++++++++++++++++++
    * Right Ultra Sensor
    *+++++++++++++++++++*/
    calc_dist2:
    
    BSF state, EVALUATE_STATE, USE_ACCESS_BANK
    
    bcf ultra_sound_flags, SEN2_DATA_READY_FLAG, USE_ACCESS_BANK
    
    ;Disable interrutps before handling sensitive variables
    bcf INTCON, 7
    sub16f ECHO_TIME_2_, val10cm, Dist
    bsf INTCON, 7
    
    BNC less_10_2
    
    bcf state, SENSOR_RIGHT_OBSTACLE, USE_ACCESS_BANK


    RETURN
    
    less_10_2:

    bsf state, SENSOR_RIGHT_OBSTACLE, USE_ACCESS_BANK
  
    RETURN
   /*++++++++++++++++++++
    * Left  Ultra Sensor
    *+++++++++++++++++++*/
    calc_dist3:
   
    BSF state, EVALUATE_STATE, USE_ACCESS_BANK
    
    bcf ultra_sound_flags, SEN3_DATA_READY_FLAG, USE_ACCESS_BANK
    
    ;Disable interrutps before handling sensitive variables
    bcf INTCON, 7
    sub16f ECHO_TIME_3_, val10cm, Dist
    bsf INTCON, 7
    
    BNC less_10_3
    bcf state, SENSOR_LEFT_OBSTACLE, USE_ACCESS_BANK
  

    RETURN
    
    less_10_3:
    
 
    bsf state, SENSOR_LEFT_OBSTACLE, USE_ACCESS_BANK
 
    RETURN
/*--------------------------------------------
*     Feedback Control of DC Motors
*---------------------------------------------*/   
PI_control_left:
    
    bcf control_flags, LEFT_WHEEL_FLAG, USE_ACCESS_BANK

    ;Disable interrutps before handling sensitive variables
    bcf INTCON, 7
    sub16f SpeedLeft, time_ref, error_term	
    bsf INTCON, 7

    ;Kp * Error  ,  Kp is represented as a fraction, with the denominator being a power of 2
    mull_16fl error_termH, error_termL, Kp_numH, Kp_numL, result3, result2, result1, result0 ; * by Kp numerator.
    movff result0, P_termL
    movff result1, P_termH
    ; Ki * integral of Error
    add16f error_term, old_err_left, temp_res
    mull_16fl temp_resH, temp_resL, Ki_numH, Ki_numL, result3, result2, result1, result0 ; * by Kp numerator.
    movff result0, I_termL
    movff result1, I_termH
    ; Update Old error Term for next time
    movff error_termH, old_err_leftH
    movff error_termL, old_err_leftL
    ; Kp/4 and Ki/4
    shiftRight16 P_term
    shiftRight16 P_term
        
    shiftRight16 I_term
    shiftRight16 I_term
	
    ; Pterm <- Kp/4 * Error + Ki/4 * Integral(Error)
    add16f P_term, I_term, P_term 
	; Negative comparison 
    btfsc P_termH, 7, USE_ACCESS_BANK; if 7th bit = 0 (positive), skip
    goto P_neg_comparison_left 

    ; Is the term too big ?
    movlw 00001000B ;High byte of 1024, which is max value of u we accept as its max of duty cycle
    CPFSLT P_termH, USE_ACCESS_BANK
    goto lower_u_left


    mov16ff P_term, DC_Left
    goto control_out_left

lower_u_left:
    ;need to limit it since its higher
    movlw 00000111B
    movwf P_termH, USE_ACCESS_BANK
    setf P_termL, USE_ACCESS_BANK
    mov16ff P_term, DC_Left

    goto control_out_left

	
P_neg_comparison_left:

    mov16ff DC_min, DC_Left
    goto control_out_left

control_out_left:

    RETURN
    
    


PI_control_right:

    bcf control_flags, RIGHT_WHEEL_FLAG, USE_ACCESS_BANK
    
    ;Disable interrutps before handling sensitive variables
    bcf INTCON, 7
    sub16f SpeedRight, time_ref, error_term	
    bsf INTCON, 7
    ; error * Kp.  Kp is represented as a fraction, with the denominator being a power of 2
    mull_16fl error_termH, error_termL, Kp_numH, Kp_numL, result3, result2, result1, result0 ; * by Kp numerator.
    movff result0, P_termL
    movff result1, P_termH

    add16f error_term, old_err_right, temp_res
    mull_16fl temp_resH, temp_resL, Ki_numH, Ki_numL, result3, result2, result1, result0 ; * by Kp numerator.
    movff result0, I_termL
    movff result1, I_termH

    movff error_termH, old_err_rightH
    movff error_termL, old_err_rightL
    ; shifts ("denominator"): 
    shiftRight16 P_term
    shiftRight16 P_term
	
    shiftRight16 I_term
    shiftRight16 I_term
	
    add16f P_term, I_term, P_term
       
    btfsc P_termH, 7, USE_ACCESS_BANK ; if 7th bit = 0 (positive), skip
    goto P_neg_comparison_right 

    movlw 00001000B ;max value of u we accept as its max of duty cycle
    CPFSLT P_termH, USE_ACCESS_BANK
    goto lower_u_right
     
    mov16ff P_term, DC_Right
    goto control_out_right

lower_u_right:
    ;need to limit it since its higher than the max allowed
    movlw 00000111B
    movwf P_termH, USE_ACCESS_BANK
    setf P_termL, USE_ACCESS_BANK

    mov16ff P_term, DC_Right
    goto control_out_right

P_neg_comparison_right:


    mov16ff DC_min, DC_Right
    goto control_out_right
    
control_out_right:

    RETURN
    
		 
/*--------------------------------------------
*     Auxilliary Function
*---------------------------------------------*/ 
disable_control:
    movlw 00000000B
    movwf INTCON3 
    
    clrf slot_count_left, USE_ACCESS_BANK
    clrf slot_count_right, USE_ACCESS_BANK
    bcf control_flags, LEFT_WHEEL_FLAG, USE_ACCESS_BANK
    bcf control_flags, RIGHT_WHEEL_FLAG, USE_ACCESS_BANK
   
    
    RETURN
    
enable_control:
    movlw 00011000B
    movwf INTCON3
    RETURN

print_lcd:
    bcf wait_flag, 0, USE_ACCESS_BANK; Now we clear the flag interrupt

    // bsf LATD, PIN_LED_BLUE => OK

    movlw 0
    cpfsgt step_index, USE_ACCESS_BANK
    goto set_line1

    movlw 1
    cpfsgt step_index, USE_ACCESS_BANK
    goto set_obstacle1
    movlw 2
    cpfsgt step_index, USE_ACCESS_BANK
    goto set_obstacle2
    movlw 3
    cpfsgt step_index, USE_ACCESS_BANK
    goto set_obstacle3
    
    movlw 4
    cpfsgt step_index, USE_ACCESS_BANK
    goto set_line2

    movlw 5
    cpfsgt step_index, USE_ACCESS_BANK
    goto set_state

    clrf step_index, USE_ACCESS_BANK

    end_print_lcd:
        // bsf LATD, PIN_LED_BLUE => OK
        return

    return

set_line1:

    movff set_cursor_col9_row0, byte_write
    call lcd_write_instruction

    incf step_index, 1, USE_ACCESS_BANK

    goto end_print_lcd

set_obstacle1:
    movff obstacle_x_print, byte_write

    // If only sensor LEFT triggers an obstacle -> Go right
    btfsc state, SENSOR_LEFT_OBSTACLE, USE_ACCESS_BANK
    movff obstacle_ls_print, byte_write
    
    call lcd_write_char

    incf step_index, 1, USE_ACCESS_BANK

    goto end_print_lcd
set_obstacle2:
    movff obstacle_x_print, byte_write

    // If Front sensor detecs something -> Go left whatever other sensors
    btfsc state, SENSOR_FRONT_OBSTACLE, USE_ACCESS_BANK 
    movff obstacle_fs_print, byte_write
    
    call lcd_write_char

    incf step_index, 1, USE_ACCESS_BANK

    goto end_print_lcd
set_obstacle3:
    movff obstacle_x_print, byte_write
    
    // If Right sensor detects something -> Go left
    btfsc state, SENSOR_RIGHT_OBSTACLE, USE_ACCESS_BANK
    movff obstacle_rs_print, byte_write
    
    call lcd_write_char

    incf step_index, 1, USE_ACCESS_BANK

    goto end_print_lcd

set_line2:

    movff set_cursor_col6_row1, byte_write
    call lcd_write_instruction

    incf step_index, 1, USE_ACCESS_BANK

    goto end_print_lcd

set_state:

    btfsc state, STATE_LEFT, USE_ACCESS_BANK
    movff state_l_print, byte_write
    
    btfsc state, STATE_RIGHT, USE_ACCESS_BANK
    movff state_r_print, byte_write

    
    btfsc state, STATE_FORWARD, USE_ACCESS_BANK
    movff state_f_print, byte_write

    call lcd_write_char

    clrf step_index, USE_ACCESS_BANK

    goto end_print_lcd


print_base:
    // ----- PRINT BASE STRING 1 -----
    print_base_string1:
        movff POSTINC0, byte_write // byte_write contains "h"
        call lcd_write_char
        call delay_80us

        incf string_index, 1, USE_ACCESS_BANK // increment string_index

        movlw ARRAY_LENGTH1
        cpfsgt string_index, USE_ACCESS_BANK // if string_index > ARRAY_LENGTH1, skip next instruction
        goto print_base_string1

    // change to line 2
    call lcd_write_second_line
    call delay_80us

    // ----- PRINT BASE STRING 2 -----
    print_base_string2:
        movff POSTINC0, byte_write // byte_write contains "s"
        call lcd_write_char
        call delay_80us

        incf string_index, 1, USE_ACCESS_BANK // increment string_index

        movlw ARRAY_LENGTH
        cpfsgt string_index, USE_ACCESS_BANK // if string_index > ARRAY_LENGTH2, skip next instruction
        goto print_base_string2

    clrf string_index, 0

    return

fill_string:
    lfsr 0, string          // load "string" on FSR0 and point on the start of string

    // fill the string with "obsctacle ? / ? / ?"
    movlw CHAR_o            // put "h" in W register
    movwf POSTINC0          // write octet "h"  to adr pointed by FSR0 then increment FSR0 to point to the next case

    movlw CHAR_b 
    movwf POSTINC0          // string contains "he" ...

    movlw CHAR_s
    movwf POSTINC0

    movlw CHAR_t
    movwf POSTINC0

    movlw CHAR_a
    movwf POSTINC0
    
    movlw CHAR_c
    movwf POSTINC0
    
    movlw CHAR_l
    movwf POSTINC0

    movlw CHAR_e
    movwf POSTINC0

    movlw CHAR_2dots
    movwf POSTINC0

    movlw CHAR_a
    movwf POSTINC0
    movlw CHAR_a
    movwf POSTINC0
    movlw CHAR_a
    movwf POSTINC0
    
    movlw CHAR_s
    movwf POSTINC0

    movlw CHAR_t
    movwf POSTINC0

    movlw CHAR_a
    movwf POSTINC0

    movlw CHAR_t
    movwf POSTINC0

    movlw CHAR_e
    movwf POSTINC0

    movlw CHAR_2dots
    movwf POSTINC0
    
    movlw CHAR_l
    movwf POSTINC0
    movlw CHAR_l
    movwf POSTINC0

    return

string_mov_index:
    lfsr 0, string          // load "string" on FSR0 and point on the start of string

    movff string_index, POSTINC0 // POSTINC0 = string_index

    return

/*
-----------------------
Send a series byte of data to the LCD
@param data_write: byte to send
-----------------------
 */
lcd_write_char_string:

    // movlw 2
    // movwf string_index, 0
    // call string_mov_index

    // put the char to display in byte_write
    movff POSTINC0, byte_write // byte_write contains string[POSTINC0] = "o" then increment POSTINC0
    
    incf string_index, 1, USE_ACCESS_BANK // increment string_index

    call lcd_write_char

    return

/*
-----------------------
Send a series byte of data to the LCD
@param data_write: byte to send
-----------------------
 */
lcd_write_first_line:

    movlw LCD_SETCURSOR_LINE1
    movwf byte_write, USE_ACCESS_BANK

    call lcd_write_instruction

    return


/*
-----------------------
Send a series byte of data to the LCD
@param data_write: byte to send
-----------------------
 */
lcd_write_second_line:

    movlw LCD_SETCURSOR_LINE2
    movwf byte_write, USE_ACCESS_BANK

    call lcd_write_instruction

    return

/*
-----------------------
LCD initialization for 4-bit mode
-----------------------
 */
lcd_init: 

    // power-up delay neglected
    // delay 6 ms
    call delay_6ms

    // p64 datasheet
    call lcd_RS_E_low

    // ----- RESET SEQUENCE -----

    // put byte into byte_write
    banksel byte_write
    movlw LCD_FUNCTION_RESET
    movwf byte_write, USE_ACCESS_BANK

    call lcd_write_4
    // delay 6 ms
    call delay_6ms

    call lcd_write_4
    // delay 200 µs
    call delay_200us

    call lcd_write_4
    // delay 200 µs
    call delay_200us

    // ------------------------------

    banksel byte_write
    movlw LCD_FUNCTIONSET_4BIT
    movwf byte_write, USE_ACCESS_BANK

    call lcd_write_4
    // delay 80 µs
    call delay_80us

    // ----- SET 4-BIT MODE ------

    banksel byte_write
    movlw LCD_FUNCTIONSET_4BIT
    movwf byte_write, USE_ACCESS_BANK

    call lcd_write_instruction
    // delay 80 µs
    call delay_80us

    // ----- DISPLAY CONTROL ------
    banksel byte_write
    movlw LCD_DISPLAY_OFF
    movwf byte_write, USE_ACCESS_BANK

    call lcd_write_instruction
    // delay 80 µs
    call delay_80us

    // ----- DISPLAY CLEAR ------
    banksel byte_write
    movlw LCD_CLEAR
    movwf byte_write, USE_ACCESS_BANK

    call lcd_write_instruction
    // delay 6 ms
    call delay_6ms

    // ----- ENTRY MODE ------
    banksel byte_write
    movlw LCD_ENTRY_MODE
    movwf byte_write, USE_ACCESS_BANK

    call lcd_write_instruction
    // delay 80 µs
    call delay_80us

    // ----- DISPLAY CONTROL ------
    banksel byte_write
    movlw LCD_DISPLAY_ON
    movwf byte_write, USE_ACCESS_BANK

    call lcd_write_instruction
    // delay 80 µs
    call delay_80us

    return    

/*
-----------------------
Send a byte of data to the LCD
@param byte_write: byte to send
-----------------------
 */
lcd_write_char:
    // set RS to HIGH and E to LOW
    bsf LATD, PIN_RS
    bcf LATD, PIN_E

    // write the upper 4 bits of the byte
    call lcd_write_4 

    // byte_write << 4 : 4 * rotate left and set bit-0 to 0
    
    // rlncf f, d, a
    // Rotate Left f (no Carry)
    // f is the register to be rotated
    // d is the destination of the result
    // -> 0 = result is written to the register w
    // -> 1 = result is written to the register f itself
    // a is the RAM access bit of the register to be rotated
    // -> 0 = the register is in bank of the PIC LATD, PORTD, TRISD, ...
    // -> 1 = the register is in bank definde by me, varaiable that I define at start (here udata_acs)
    rlncf byte_write, 1, USE_ACCESS_BANK    // rotate left without carry
    btfss byte_write, 0, USE_ACCESS_BANK    // if byte[0] == 1 skip next instruction
    bcf byte_write,0, USE_ACCESS_BANK         // byte[0] = 0

    rlncf byte_write, 1, USE_ACCESS_BANK    // rotate left without carry
    btfss byte_write, 0, USE_ACCESS_BANK    // if byte[0] == 1 skip next instruction
    bcf byte_write, 0, USE_ACCESS_BANK         // byte[0] = 0

    rlncf byte_write, 1, USE_ACCESS_BANK    // rotate left without carry
    btfss byte_write, 0, USE_ACCESS_BANK    // if byte[0] == 1 skip next instruction
    bcf byte_write, 0, USE_ACCESS_BANK         // byte[0] = 0

    rlncf byte_write, 1, USE_ACCESS_BANK    // rotate left without carry
    btfss byte_write, 0, USE_ACCESS_BANK    // if byte[0] == 1 skip next instruction
    bcf byte_write, 0, USE_ACCESS_BANK         // byte[0] = 0

    // write the lower 4 bits of the byte
    call lcd_write_4

    // delay 80 µs
    //call delay_80us disable because for char, we use the delay between interrupt

    return


/*
-----------------------
Send a byte of instruction to the LCD
@param byte_write: byte to send
-----------------------
 */
lcd_write_instruction:
    call lcd_RS_E_low

    // write the upper 4 bits of the byte
    call lcd_write_4 

    // byte_write << 4 : 4 * rotate left and set bit-0 to 0

    // rlncf f, d, a
    // Rotate Left f (no Carry)
    // f is the register to be rotated
    // d is the destination of the result
    // -> 0 = result is written to the register w
    // -> 1 = result is written to the register f itself
    // a is the RAM access bit of the register to be rotated
    // -> 0 = the register is in bank of the PIC LATD, PORTD, TRISD, ...
    // -> 1 = the register is in bank definde by me, varaiable that I define at start (here udata_acs)
    rlncf byte_write, 1, USE_ACCESS_BANK    // rotate left without carry
    btfss byte_write, 0, USE_ACCESS_BANK    // if byte[0] == 1 skip next instruction
    bcf byte_write, 0, USE_ACCESS_BANK         // byte[0] = 0

    rlncf byte_write, 1, USE_ACCESS_BANK    // rotate left without carry
    btfss byte_write, 0, USE_ACCESS_BANK    // if byte[0] == 1 skip next instruction
    bcf byte_write, 0, USE_ACCESS_BANK         // byte[0] = 0

    rlncf byte_write, 1, USE_ACCESS_BANK    // rotate left without carry
    btfss byte_write, 0, USE_ACCESS_BANK    // if byte[0] == 1 skip next instruction
    bcf byte_write, 0, USE_ACCESS_BANK         // byte[0] = 0

    rlncf byte_write, 1, USE_ACCESS_BANK    // rotate left without carry
    btfss byte_write, 0, USE_ACCESS_BANK    // if byte[0] == 1 skip next instruction
    bcf byte_write, 0, USE_ACCESS_BANK         // byte[0] = 0

    // write the lower 4 bits of the byte
    call lcd_write_4
  

/*
-----------------------
Put RS and E to low
-----------------------
 */
lcd_RS_E_low:
    bcf LATD, PIN_RS
    bcf LATD, PIN_E
    
    return 

/* 
-----------------------
Send 4 bits to the LCD
@param byte_write: byte to send
-----------------------
 */
lcd_write_4:
    // set D4-D7 to low and high if necessary
    bcf LATA, PIN_D7
    btfsc byte_write, 7, USE_ACCESS_BANK  // skip next instruction if byte[7] is clear (== 0) / , 0 means the register in access bank
    bsf LATA, PIN_D7        // set D7 to high

    bcf LATA, PIN_D6
    btfsc byte_write, 6, USE_ACCESS_BANK
    bsf LATA, PIN_D6

    bcf LATA, PIN_D5
    btfsc byte_write, 5, USE_ACCESS_BANK
    bsf LATA, PIN_D5
    
    bcf LATA, PIN_D4
    btfsc byte_write, 4, USE_ACCESS_BANK
    bsf LATA, PIN_D4

    bsf LATD, PIN_E
    // delay 1 µs
    bcf LATD, PIN_E
    // delay 1 µs
    
    return

delay_200us:
    movlw COUNT1_200us
    movwf count1, USE_ACCESS_BANK
    movlw COUNT2_200us
    movwf count2, USE_ACCESS_BANK
    call wait_loop
    return

delay_80us:
    movlw COUNT1_80us
    movwf count1, USE_ACCESS_BANK
    movlw COUNT2_80us
    movwf count2, USE_ACCESS_BANK
    call wait_loop
    return

delay_6ms:
    movlw COUNT1_6ms
    movwf count1, USE_ACCESS_BANK
    movlw COUNT2_6ms
    movwf count2, USE_ACCESS_BANK
    call wait_loop
    return

wait_loop:  

  loop2:
  
  loop1:
    // decfsz f, d, a
    // Decrement f, Skip if zero
    // f is the register to be decremented
    // d is the destination of the result
    // -> 0 = result is written to the register w
    // -> 1 = result is written to the register f itself
    // a is the RAM access bit of the register to be decremented
    // -> 0 = the register is in bank of the PIC LATD, PORTD, TRISD, ...
    // -> 1 = the register is in bank definde by me, varaiable that I define at start (here udata_acs)
    decfsz count1, 1, USE_ACCESS_BANK   ; décrémenter compteur1 
    goto loop1         ; si pas 0, boucler

    decfsz count2, 1, USE_ACCESS_BANK   ; si 0, décrémenter compteur 2 
    goto loop2         ; si count2 pas 0, recommencer boucle1 
    return             ; retour de la sous-routine


/*
-----------------------
Put LED green and blue to low
-----------------------
 */
lcd_LED_low:
    bcf LATD, PIN_LED_GREEN
    bcf LATD, PIN_LED_BLUE
    
    return 