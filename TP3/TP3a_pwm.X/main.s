PROCESSOR 18F25K40
#include <xc.inc>

; Configuration ================================================================
config FEXTOSC = OFF           ; Pas de source d'horloge externe
config RSTOSC = HFINTOSC_64MHZ ; Horloge interne de 64 MHz
config WDTE = OFF              ; Desactiver le watchdog    timer
    
PSECT   code, abs
   
; Vecteur de reset =============================================================
org     0x000
goto init 
   
; Vecteur d'interruption haute priorite ========================================
org     0x008
goto High_ISR 

; Vecteur d'interruption basse priorite ========================================
org     0x018
goto Low_ISR 

; Programme principal ==========================================================
org 0x100   

init:

    call init_led_0
    call init_timer2
    call init_PWM3   
    goto loop
    

init_led_0:

    bcf TRISC, 0
    banksel ANSELC
    bsf ANSELC, 0

    return



init_timer2:
    banksel T2TMR
    clrf    T2TMR
    
    banksel T2PR
    movlw   249  
    movwf   T2PR
    
    banksel T2CON
    movlw 0b11110000
    movwf T2CON
    
    banksel T2HLT
    clrf    T2HLT
    
    banksel T2CLKCON
    movlw 0b00000001
    movwf T2CLKCON
    
    banksel T2RST
    clrf    T2RST
    

    return
    
init_PWM3:

    banksel PWM3DCL
    clrf PWM3DCL

    banksel PWM3DCH
    movlw 50
    movwf PWM3DCH

    banksel PWM3CON
    movlw   0b10000000
    movwf   PWM3CON

    banksel RC0PPS
    movlw 0x07
    movwf RC0PPS


loop:
    ; Boucle infinie
    goto loop

; Routines d'interruption ======================================================    
High_ISR:
    retfie
    
Low_ISR:  
    retfie
     
end