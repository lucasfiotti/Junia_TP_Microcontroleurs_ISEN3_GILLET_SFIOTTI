PROCESSOR 18F25K40
#include <xc.inc>

config FEXTOSC = OFF           ; Pas de source d'horloge externe
config RSTOSC = HFINTOSC_64MHZ ; Horloge interne de 64 MHz
config WDTE = OFF              ; Desactiver le watchdog    timer

PSECT   code, abs
    
Ho equ 0x20
Lo equ 0x21

org     0x000
goto init
 
org     0x100

init: 
    banksel ANSELC
    clrf    ANSELC
    banksel TRISC
    clrf    TRISC

    clrf Ho
    clrf Lo
    goto loop

loop:
    incf Lo
    btfsc   STATUS, 2
    incf    Ho

    movf    Ho, w
    banksel LATC
    movwf   LATC
    
     goto    loop

end