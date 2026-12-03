; Les boutons BP0 et BP1 sont respectivement connectés aux ports RA7 et RA6
; La valeur logique lue par les boutons sera 0 parce que les boutons sont connectés à une résistance de pull-up
PROCESSOR 18F25K40
#include <xc.inc>

; Configuration ================================================================
config FEXTOSC = OFF           ; Pas de source d'horloge externe
config RSTOSC = HFINTOSC_64MHZ ; Horloge interne de 64 MHz
config WDTE = OFF              ; Desactiver le watchdog    timer
    
PSECT   code, abs
   
Timer equ 0x20
Timer2 equ 0x21
   
; Vecteur de reset =============================================================
org     0x000
goto init 
   
; Programme principal ==========================================================
org 0x100   

init:
    banksel ANSELA
    bcf     ANSELA, 7               
    bsf     TRISA, 7 
    bcf     ANSELA, 6              
    bsf     TRISA, 6
    clrf    ANSELC 
    clrf    TRISC 
    bsf	    STATUS,0
    
    clrf    LATC
    bsf	    LATC, 0
    goto loop


rotate_left:
    
    incf    Timer
    btfsc   STATUS, 0
    
    incf    Timer2 
    btfsc    STATUS, 0
    rlncf    LATC, f
    
    btfss PORTA, 6
    goto rotate_right
    
    goto    rotate_left

rotate_right:
    
    incf    Timer
    btfsc   STATUS, 0
    
    incf    Timer2 
    btfsc    STATUS, 0
    rrncf    LATC, f
    
    btfss PORTA, 7
    goto rotate_left
    
    goto    rotate_right

loop:
    btfss PORTA, 7
    goto rotate_left
    
    btfss PORTA, 6
    goto rotate_right


    ; Boucle infinie
    goto loop

     
end