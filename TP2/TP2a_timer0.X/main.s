PROCESSOR 18F25K40
#include <xc.inc>

; Configuration ================================================================
config FEXTOSC = OFF           ; Pas de source d'horloge externe
config RSTOSC = HFINTOSC_64MHZ ; Horloge interne de 64 MHz
config WDTE = OFF              ; Desactiver le watchdog	timer
	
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
    banksel LATB
    bcf     LATB, 4
    banksel ANSELB
    bcf     ANSELB, 4      
    banksel TRISB
    bcf     TRISB, 4 
    banksel T0CON0
    movlw 0b10000000
    movwf T0CON0
    banksel T0CON1
    movlw 0b01001111
    movwf T0CON1
    banksel TMR0H
    movlw 0b11111111
    movwf TMR0H
    banksel TMR0L
    movlw 0b00000000
    movwf TMR0L
    goto    loop

loop: 
    banksel PIR0
    btfss PIR0, 5
    goto loop

    bcf PIR0, 5
    
    btfss LATB, 4
    goto allumer
    
    bcf LATB, 4
        
    goto loop

allumer:
    bsf LATB, 4
    goto loop

; Routines d'interruption ======================================================    
High_ISR:
    retfie
    
Low_ISR:  
    retfie
     
end
