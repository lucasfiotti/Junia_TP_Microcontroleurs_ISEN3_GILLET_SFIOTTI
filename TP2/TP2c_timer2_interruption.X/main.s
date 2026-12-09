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
    ; Initialisation
    call init_led
    call init_matrix
    call init_timer2 
    call init_interruptions
    
    goto    loop
    
init_interruptions:
    banksel IPR4
    bsf	    IPR4, 1 
    banksel PIR4
    bcf     PIR4, 1            
    banksel PIE4
    bsf     PIE4, 1
    banksel INTCON
    bsf INTCON, 7
    bsf INTCON, 5
    
    return
    

init_led:
    banksel LATB
    bcf     LATB, 4

    banksel ANSELB
    bcf     ANSELB, 4  
    
    banksel TRISB
    bcf     TRISB, 4 

    return

init_matrix:
    banksel LATB
    bcf     LATB, 5

    banksel ANSELB
    bcf     ANSELB, 5 
   
    banksel TRISB
    bcf     TRISB, 5    
  
    return

init_timer0:
    banksel T0CON0
    movlw   0b10000000
    movwf   T0CON0

    banksel T0CON1
    movlw   0b01001111
    movwf   T0CON1

    banksel TMR0H
    movlw   0b11111111
    movwf   TMR0H

    banksel TMR0L
    movlw   0b00000000
    movwf   TMR0L

    return

init_timer2:

    banksel T2TMR
    clrf    T2TMR

    banksel T2PR
    movlw   159  
    movwf   T2PR

    banksel T2CON
    movlw 0b10000000
    movwf T2CON

    banksel T2HLT
    clrf    T2HLT

    banksel T2CLKCON
    movlw   0b00000001     
    movwf   T2CLKCON

    banksel T2RST
    clrf    T2RST

    banksel PIR4
    bcf     PIR4, 1

    return


loop: 
    
    goto loop


; Routines d'interruption ======================================================    
High_ISR:
    banksel PIR4
    bcf PIR4, 1
    
    banksel LATB
    btg LATB, 5
    
    retfie
    
Low_ISR:  
    retfie
     
end