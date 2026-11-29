*-----------------------------------------------------------
* INTRO SCREEN
*-----------------------------------------------------------

; ----------------------------------------------------------
ISCINIT
; INITIALIZE INTRO SCREEN.
; INPUT     : NONE
; OUTPUT    : NONE
; MODIFIES  : NONE 
; ----------------------------------------------------------
            CLR.W   (ISCTIMER)
            RTS
            
; ----------------------------------------------------------
ISCUPD
; UPDATES THE INTRO SCREEN.
; INPUT     : NONE
; OUTPUT    : NONE
; MODIFIES  : NONE 
; ----------------------------------------------------------

            BTST.B  #4,(KBDVAL)
            BEQ     .CONT
            MOVE.W  #2,(STANEXT)
            
.CONT       ADDQ.W  #1,(ISCTIMER)
            CMP.W   #ISCMAXTIM,(ISCTIMER)
            BLT     .DONE
            MOVE.W  #1,(STANEXT)
            
.DONE       RTS
            
; ----------------------------------------------------------
ISCPLOT
; PLOT THE INTRO SCREEN.
; INPUT     : NONE
; OUTPUT    : NONE
; MODIFIES  : NONE 
; ----------------------------------------------------------
            MOVEM.L D0-D1/A0,-(A7)
            
            CLR.L   D1
            MOVE.B  #81,D0
            TRAP    #15
            
            LEA     .TXT1,A0
            MOVE.B  #8,D0
            JSR     UTLPRINT
            
            BTST.B  #4,(SCRCYCCT)
            BEQ     .DONE
            
            LEA     .TXT2,A0
            MOVE.B  #30,D0
            JSR     UTLPRINT
            
.DONE       MOVEM.L (A7)+,D0-D1/A0

            RTS
.TXT1       DC.B    'PACMAN 68K',0
.TXT2       DC.B    'PRESS SPACE TO START',0
            DS.W    0
            
*~Font name~Fixedsys~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
