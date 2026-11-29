*-----------------------------------------------------------
* WINNER SCREEN
*-----------------------------------------------------------

; ----------------------------------------------------------
WININIT
; INITIALIZE WINNER SCREEN.
; INPUT     : NONE
; OUTPUT    : NONE
; MODIFIES  : NONE 
; ----------------------------------------------------------
            RTS
            
; ----------------------------------------------------------
WINUPD
; INITIALIZE WINNER SCREEN.
; INPUT     : NONE
; OUTPUT    : NONE
; MODIFIES  : NONE 
; ----------------------------------------------------------
            BTST.B  #6,(KBDVAL)
            BEQ     .CONT
            CLR.W  (STANEXT)
.CONT       RTS
        
; ----------------------------------------------------------
WINPLOT
; PLOT THE INTRO SCREEN.
; INPUT     : NONE
; OUTPUT    : NONE
; MODIFIES  : NONE 
; ----------------------------------------------------------
            MOVEM.L D0-D1/A0,-(A7)
            
            ; PRINT TXT1
            CLR.L   D1
            MOVE.B  #81,D0
            TRAP    #15
            
            LEA     .TXT1,A0
            MOVE.B  #8,D0
            JSR     UTLPRINT
            
            ; PRINT TXT2
            BTST.B  #4,(SCRCYCCT)
            BEQ     .DONE
            
            LEA     .TXT2,A0
            MOVE.B  #30,D0
            JSR     UTLPRINT
            
.DONE       MOVEM.L (A7)+,D0-D1/A0

            RTS
.TXT1       DC.B    'YOU WON!',0
.TXT2       DC.B    'PRESS SHIFT TO CONTINUE',0
            DS.W    0
            
*~Font name~Fixedsys~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
