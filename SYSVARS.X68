*-----------------------------------------------------------
* SYSTEM VARIABLES
*-----------------------------------------------------------

; --- KEYBOARD RELATED VARIABLES ---------------------------

KBDVAL      DS.B    1       ;KEY STATE
            DS.W    0

; --- TIMED INTERRUPT RELATED VARIABLES --------------------

SCRINTCT    DS.B    1       ;INTERRUPT COUNT
SCRCYCCT    DS.B    1       ;CYCLE COUNTER
            DS.W    0
            
; --- FRAMERATE COUNTER RELATED VARIABLES ------------------

FRAMERT     DS.B    1       ;FRAMERATE SHOWN IN SCREEN
            DS.W    0

TOTALFR     DS.B    1       ;TOTAL FRAMES COUNTED IN ONE SECOND
            DS.W    0




*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
