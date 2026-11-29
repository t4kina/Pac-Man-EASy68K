*-----------------------------------------------------------
* GAME MANAGEMENT
*-----------------------------------------------------------

; ----------------------------------------------------------
GAMEINIT
; INITIALIZES GAME.
; INPUT     : NONE
; OUTPUT    : NONE
; MODIFIES  : NONE 
; ----------------------------------------------------------
            MOVEM.L D0-D1,-(A7)

            JSR     PACINIT
            JSR     MAPINIT
            JSR     SCOINIT
            JSR     FRCINIT
        
            CMP.W   #0,(AGLCR)
            BNE     .CONT
            LEA.L   GHOINIT,A1
            LEA.L   GHOUPD,A2
            LEA.L   GHOPLOT,A3
            MOVE.W  #1,D0
            MOVE.W  #3,D1
.AGENT      JSR     AGLADD
            DBRA    D1,.AGENT
            MOVE.W  #1,(AGLCR)
            
.CONT       MOVEM.L (A7)+,D0-D1
            
            RTS

; ----------------------------------------------------------
GAMEUPD
; UPDATES THE GAME.
; INPUT     : NONE
; OUTPUT    : NONE
; MODIFIES  : NONE 
; ----------------------------------------------------------
            JSR     AGLUPD
            BRA     PACUPD

; ----------------------------------------------------------
GAMEPLOT
; PLOTS THE GAME.
; INPUT     : NONE
; OUTPUT    : NONE
; MODIFIES  : NONE 
; ----------------------------------------------------------
            JSR     MAPPLOT
            JSR     AGLPLOT
            JSR     PACPLOT 
            JSR     SCOPLOT
            BRA     FRCPLOT

*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
