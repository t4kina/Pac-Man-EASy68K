*-----------------------------------------------------------
* INSTRUCTIONS SCREEN
*-----------------------------------------------------------

; ----------------------------------------------------------
INSTRINIT
; INITIALIZE INSTRUCTION SCREEN.
; INPUT     : NONE
; OUTPUT    : NONE
; MODIFIES  : NONE 
; ----------------------------------------------------------
            CLR.W   (ISCTIMER)
            RTS
            
; ----------------------------------------------------------
INSTRUPD
; UPDATES INSTRUCTION SCREEN.
; INPUT     : NONE
; OUTPUT    : NONE
; MODIFIES  : NONE 
; ----------------------------------------------------------
            BTST.B  #4,(KBDVAL)
            BEQ     .CONT
            MOVE.W  #2,(STANEXT)
            
.CONT       ADDQ.W  #1,(ISCTIMER)
            CMP.W   #INSMAXTIM,(ISCTIMER)
            BLT     .DONE
            CLR.W   (STANEXT)
            
.DONE       RTS
            RTS

; ----------------------------------------------------------
INSTRPLOT
; PLOT THE INTRO SCREEN.
; INPUT     : NONE
; OUTPUT    : NONE
; MODIFIES  : NONE 
; ----------------------------------------------------------
            MOVEM.L D0-D1/A0-A1,-(A7)
            
            CLR.L   D1
            MOVE.B  #81,D0
            TRAP    #15
            
            MOVE.B  #12,D0
            LEA     .TXTLST,A1
.LOOP       MOVE.L  (A1)+,D1
            BEQ     .JMP
            MOVE.L  D1,A0
            JSR     UTLPRINT
            ADDQ.B  #1,D0
            BRA     .LOOP
            
.JMP        BTST.B  #4,(SCRCYCCT)
            BEQ     .DONE
            
            LEA     .TXT8,A0
            MOVE.B  #30,D0
            JSR     UTLPRINT
            
.DONE       MOVEM.L (A7)+,D0-D1/A0-A1

            RTS
.TXT1       DC.B    'EAT ALL THE POINTS AND TRY NOT TO BE EATEN BY GHOSTS!',0
.TXT2       DC.B    'MOVE PAC-MAN USING KEYBOARD:',0
.TXT3       DC.B    'USE UP KEY TO MOVE UP',0
.TXT4       DC.B    'USE DOWN KEY TO MOVE DOWN',0
.TXT5       DC.B    'USE RIGTH KEY TO MOVE RIGTH',0
.TXT6       DC.B    'USE LEFT KEY TO MOVE LEFT',0
.TXT7       DC.B    'ANYWAY, REMEMBER THE MOST IMPORTANT THING: ENJOY!',0
.TXT8       DC.B    'PRESS SPACE TO START',0
            DS.W    0
.TXTLST     DC.L    .TXT1,.TXT2,.TXT3,.TXT4,.TXT5,.TXT6,.TXT7,0
            

*~Font name~Fixedsys~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
