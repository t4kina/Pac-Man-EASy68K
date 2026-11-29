; ==============================================================================
; MAP MANAGEMENT
; ==============================================================================

; ------------------------------------------------------------------------------
MAPINIT
; INITIALIZE THE MAP.
; INPUT    : NONE 
; OUTPUT   : NONE
; MODIFIES : NONE
; ------------------------------------------------------------------------------
            MOVEM.L D0/A0-A1,-(A7)
            
            LEA.L   MAPA,A0
            MOVE.W  #SQUNUMB,D0
.LOOP2      MOVEA.L A0,A1
            CMP.B   #2,(A0)+
            BNE     .CONT
            MOVE.B  #0,(A1)
.CONT       DBRA    D0,.LOOP2

            MOVEM.L (A7)+,D0/A0-A1
            RTS
            
; ------------------------------------------------------------------------------
MAPPLOT
; PLOT THE MAP.
; INPUT    : NONE 
; OUTPUT   : NONE
; MODIFIES : NONE
; ------------------------------------------------------------------------------

            MOVEM.L D0-D5/A0,-(A7)

            ; SET CONTOUR COLOR
            MOVE.B  #80,D0
            MOVE.L  #MAPPCOL,D1
            TRAP    #15
            
            ; SET FILL COLOR
            MOVE.B  #81,D0
            MOVE.L  #MAPFCOL,D1
            TRAP    #15
            
            ; DEFINE COORDINATES
            LEA.L   MAPA,A0
     
            MOVE.W  #SQUNUMB,D5
            
            MOVE.W  #LX,D1
            MOVE.W  #UY,D2
            MOVE.W  #RX,D3
            MOVE.W  #LY,D4
            
            BRA     .DRAW_S         
            
            ; IF THE MAXLINE IS REACHED, RESET VALUES AND SKIP A LINE          
.LOOP       CMP.W   #MAXLINE,D3             
            BNE     .NREACHED
            
            ADD.W   #SQUDIM,D2
            ADD.W   #SQUDIM,D4
            MOVE.W  #48,D1
            MOVE.W  #64,D3
            BRA     .DRAW_S
            
            
.NREACHED   ADD.W   #SQUDIM,D1
            ADD.W   #SQUDIM,D3
            
.DRAW_S     CMP.B   #1,(A0)+
            BGT     .DONE
            BEQ     .DRAWSQU
            JSR     .DRWPOINT
            BRA     .DONE
            
           
            ; DRAW SQUARE
.DRAWSQU    MOVE.B  #87,D0
            TRAP    #15
.DONE       DBRA    D5,.LOOP
            
            MOVEM.L (A7)+,D0-D5/A0

            RTS
            
; ------------------------------------------------------------------------------            
.DRWPOINT
; PLOT THE POINTS OF THE MAP.
; INPUT    : NONE 
; OUTPUT   : NONE
; MODIFIES : NONE
; ------------------------------------------------------------------------------

            MOVEM.L D0-D4,-(A7)

            MOVE.W D1,A6

            ; SET CONTOUR COLOR
            MOVE.B  #80,D0
            MOVE.L  #$00FFFFFF,D1
            TRAP    #15

            ; SET FILL COLOR
            MOVE.B  #81,D0
            MOVE.L  #$00FFFFFF,D1
            TRAP    #15

            MOVE.W A6,D1

            ADD.W  #7,D1
            ADD.W  #7,D2
            SUB.W  #7,D3
            SUB.W  #7,D4
            MOVE.W #88,D0
            TRAP   #15

            ; RESET THE BRUSH COLOURS
            ; SET CONTOUR COLOR
            MOVE.B  #80,D0
            MOVE.L  #MAPPCOL,D1
            TRAP    #15

            ; SET FILL COLOR
            MOVE.B  #81,D0
            MOVE.L  #MAPFCOL,D1
            TRAP    #15

            MOVEM.L (A7)+,D0-D4
            
            RTS














*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
