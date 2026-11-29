*-----------------------------------------------------------
* FRAMERATE COUNTER MANAGEMENT
*-----------------------------------------------------------

; ----------------------------------------------------------
FRCINIT
; INITIALIZE THE FRAMERATE COUNTER.
; INPUT     : NONE
; OUTPUT    : NONE
; MODIFIES  : NONE 
; ----------------------------------------------------------
            CLR.B   (FRAMERT)
            MOVE.B  #FPS,(FRAMERT)
            RTS
            
; ----------------------------------------------------------
FRCPLOT
; PLOT THE SCOREBOARD.
; INPUT     : NONE
; OUTPUT    : NONE
; MODIFIES  : NONE 
; ----------------------------------------------------------

            MOVEM.L D0-D1/A1,-(A7)
            
            ;SET BACKGROUND COLOR
            MOVE.W  #81,D0
            MOVE.W  #FRCFCOL,D1
            TRAP    #15
            
            ;SET FIRST LINE POSITION
            MOVE.W  #11,D0
            MOVE.W  #FRCLINE1,D1
            TRAP    #15
            CLR.W   D1
            
            ;PRINT FIRST LINE
            LEA     .TXT1,A1
            CLR.L   D1
            MOVE.B  #FPS,D1
            MOVE.B  #17,D0
            TRAP    #15
            
            ;SET SECOND LINE POSITION
            MOVE.W  #11,D0
            MOVE.W  #FRCLINE2,D1
            TRAP    #15
            CLR.W   D1
            
            ;PRINT SECOND LINE
            LEA     .TXT2,A1
            CLR.L   D1
            MOVE.B  (FRAMERT),D1
            MOVE.B  #17,D0
            TRAP    #15
            
            MOVEM.L (A7)+,D0-D1/A1
            
            RTS
            
.TXT1   DC.B    'GOAL: ',0
.TXT2   DC.B    'ACTUAL: ',0



*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
