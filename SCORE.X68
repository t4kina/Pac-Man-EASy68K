*-----------------------------------------------------------
* SCOREBOARD MANAGEMENT
*-----------------------------------------------------------

; ----------------------------------------------------------
SCOINIT
; INITIALIZE THE SCOREBOARD.
; INPUT     : NONE
; OUTPUT    : NONE
; MODIFIES  : NONE 
; ----------------------------------------------------------
            CLR.W   (SCORE)
            CLR.W   (LIVES)
            MOVE.W  #3,(LIVES)
            RTS
            
; ----------------------------------------------------------
SCOPLOT
; PLOT THE SCOREBOARD.
; INPUT     : NONE
; OUTPUT    : NONE
; MODIFIES  : NONE 
; ----------------------------------------------------------

            MOVEM.L D0-D1/A1,-(A7)

            ;SET BACKGROUND COLOR
            MOVE.W  #81,D0
            MOVE.W  #SCOFCOL,D1
            TRAP    #15
            
            ;SET FIRST LINE POSITION
            MOVE.W  #11,D0
            MOVE.W  #SCOLINE1,D1
            TRAP    #15
            
            ;PRINT FIRST LINE
            LEA     .TXT1,A1
            CLR.L   D1
            MOVE.W  (SCORE),D1
            MOVE.B  #17,D0
            TRAP    #15
            
            ;SET SECOND LINE POSITION
            MOVE.W  #11,D0
            MOVE.W  #SCOLINE2,D1
            TRAP    #15
            
            ;PRINT SECOND LINE
            LEA     .TXT2,A1
            CLR.L   D1
            MOVE.W  (LIVES),D1
            MOVE.B  #17,D0
            TRAP    #15
            
            MOVEM.L (A7)+,D0-D1/A1
            
            RTS
            
.TXT1   DC.B    'SCORE: ',0
.TXT2   DC.B    'LIVES: ',0







*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
