*-----------------------------------------------------------
* GHOST MANAGEMENT (AGENT)
* GHOPOSX (W) (A0)
* GHOPOSY (W) 2(A0)
* GHOVELX (W) 4(A0)
* GHOVELY (W) 6(A0)
* GHOMODE (W) 8(A0)
* GHOCOLOR(W) 10(A0)
*-----------------------------------------------------------

; ----------------------------------------------------------
GHOINIT
; INITIALIZE GHOSTS.
; INPUT     : A0 -> POINTER TO THE INSTANCE VARIABLES
; OUTPUT    : NONE
; MODIFIES  : NONE 
; ----------------------------------------------------------
            MOVEM.L D0-D1/A1,-(A7)
            
            MOVE.W  (GHONUM),D0
            MOVE.W  D0,D1
            LSR.W   #2,D1
            MOVE.W  D1,10(A0)
            LEA     .POSVEC,A1
            MOVE.L  (A1,D0),(A0)
            ADDQ.W  #4,(GHONUM)
            CMP.W   #16,(GHONUM)
            BNE     .BRANCH
            CLR.W   (GHONUM)
            
.BRANCH     MOVE.W  #GHOSPEED,4(A0)
            MOVE.W  #GHOSPEED,6(A0)
            MOVE.W  #1,8(A0)
            
            MOVEM.L (A7)+,D0-D1/A1
            RTS
 
.POSVEC     DC.W    72,536    ;0
            DC.W    536,72    ;4
            DC.W    72,72     ;8
            DC.W    536,536   ;12  
            
; ----------------------------------------------------------
GHOUPD
; UPDATES PACMAN.
; INPUT     : A0 -> POINTER TO THE INSTANCE VARIABLES
; OUTPUT    : NONE
; MODIFIES  : NONE 
; ----------------------------------------------------------
            
            MOVEM.L D0-D7/A0-A6,-(A7)
            CLR.L   D2
            CLR.L   D3
            
            ; STORE GHOST COORDINATES
            MOVE.W  (A0),D0
            MOVE.W  2(A0),D1
            
            ; CHECK WHERE GHOST IS IN THE MAP TO PROGRAM COLLISIONS. WE'LL HAVE THE
            ; COORDINATES OF FOUR POINTS OF THE GHOST'S BOUNDING BOX TO CHECK COLLISIONS
            LEA.L   MAPA,A5
            MOVE.W  D0,D2
            MOVE.W  D0,D4
            SUBQ.W  #8,D4
            MOVE.W  D0,D5
            ADDQ.W  #7,D5
            MOVE.W  D1,D3
            MOVE.W  D1,D6
            SUBQ.W  #8,D6
            MOVE.W  D1,D7
            ADDQ.W  #7,D7
            
            ; HIGHER POINT
            LSR.W   #4,D2
            SUBQ.W  #3,D2
            LSR.W   #4,D6
            SUBQ.W  #3,D6
            LSL.W   #5,D6
            ADD.W   D2,D6
            MOVEA.L A5,A1
            ADD.L   D6,A1
            
            ; RIGHT POINT
            LSR.W   #4,D5
            SUBQ.W  #3,D5
            LSR.W   #4,D3
            SUBQ.W  #3,D3
            LSL.W   #5,D3
            ADD.W   D3,D5
            MOVEA.L A5,A2
            ADD.L   D5,A2
            
            ; LEFT POINT
            LSR.W   #4,D4
            SUBQ.W  #3,D4
            ADD.W   D3,D4
            MOVEA.L A5,A3
            ADD.L   D4,A3
            
            ; LOWER POINT
            LSR.W   #4,D7
            SUBQ.W  #3,D7
            LSL.W   #5,D7
            ADD.W   D2,D7
            MOVEA.L A5,A4
            ADD.L   D7,A4
            
            ; CHECK PACMAN COLLISIONS
.CHKPAC     MOVE.W  (PACPOSX),D2
            SUB.W   D0,D2
            BPL     .ISPOS
            NEG.W   D2
.ISPOS      CMP.W   #PACRAD+GHORAD,D2
            BGT     .CONT
            MOVE.W  (PACPOSY),D2
            SUB.W   D1,D2
            BPL     .ISPOS2
            NEG.W   D2
.ISPOS2     CMP.W   #PACRAD+GHORAD,D2
            BGT     .CONT
            
            ; PACMAN COLLISION
            MOVE.B  #SNDDEATH,D7
            TRAP    #SNDPLTN
            MOVE.W  (LIVES),D2
            CMP     #0,D2
            BGT     .JUMP
            MOVE.W  #4,(STANEXT)
.JUMP       SUBQ.W  #1,D2
            MOVE.W  D2,(LIVES)
            MOVE.W  #296,(PACPOSX)
            MOVE.W  #264,(PACPOSY)
            
            ; RESET GHOST POSITION
            MOVE.W  #72,D0
            MOVE.W  #72,D1
            BRA     .DONE
            
            ; NOW WE HAVE TO CHECK THE DISTANCE BETWEEN GHOST AND PACMAN
            ; D2 -> X DISTANCE
            ; D3 -> Y DISTANCE
.CONT       MOVE.W  (PACPOSX),D2
            MOVE.W  (PACPOSY),D3
            SUB.W   D0,D2
            BEQ     .ZERO1
            BPL     .ISPOS3
            
            NEG.W   D2
            NEG.W   4(A0)
.ISPOS3     SUB.W   D1,D3
            BEQ     .ZERO2
            BPL     .ISPOS4
            
            NEG.W   D3
            NEG.W   6(A0)
            BRA     .ISPOS4

.ZERO1      MOVE.W  #0,4(A0)
            BRA     .ISPOS3
.ZERO2      MOVE.W  #0,6(A0)
            
            ; WE HAVE TO KNOW IF GHOPOSY-8 IS 16 MULTIPLE TO ALLOW THE HORIZONTAL MOVEMENT
.ISPOS4     MOVE.W  D1,D5
            SUBQ.W  #8,D5
            DIVU.W  #SQUDIM,D5
            LSR.L   #8,D5
            LSR.L   #8,D5
            CMP.W   #0,D5
            ; D5 IS A BOOLEAN -> (0 -> GHOST CAN'T MOVE HORIZONTALLY) OR (1 -> GHOST CAN)
            BNE     .JMP
            MOVE.W  #1,D5
            BRA     .CHKY
.JMP        MOVE.W  #0,D5

            ; WE HAVE TO KNOW IF GHOPOSX-8 IS 16 MULTIPLE TO ALLOW THE VERTICAL MOVEMENT
.CHKY       MOVE.W  D0,D6
            SUBQ.W  #8,D6
            DIVU.W  #SQUDIM,D6
            LSR.L   #8,D6
            LSR.L   #8,D6
            CMP.W   #0,D6
            ; D6 IS A BOOLEAN -> (0 -> GHOST CAN'T MOVE VERTICALLY) OR (1 -> GHOST CAN)
            BNE     .JMP2
            MOVE.W  #1,D6
            BRA     .MOVE
.JMP2       MOVE.W  #0,D6
            
            ; DECIDES WHERE TO MOVE COMPARING DISTANCES
            ; D4 WILL BE A BOOLEAN -> (0 -> XGREATEST) OR (1 -> YGREATEST)
.MOVE       CMP.W   D2,D3
            BPL     .YGREATEST
            
.XGREATEST  MOVE.W  #0,D4
            CMP.W   #0,D5
            BEQ     .YGREATEST
            ADD.W   4(A0),D0
            JSR     HORIZ
            BRA     .CHKHORIZ1
            
.YGREATEST  MOVE.W  #1,D4
            CMP.W   #0,D6
            BEQ     .XGREATEST
            ADD.W   6(A0),D1
            JSR     VERT
            
            
            ; CHECK HORIZONTAL COLLISIONS WITH MAP
.CHKHORIZ1  ADDQ.L  #1,A3
            CMPI.B  #1,(A3)
            BEQ     .COLRGT
            
.CHKHORIZ2  SUBQ.L  #1,A2
            CMPI.B  #1,(A2)
            BEQ     .COLLFT
            
            ; CHECK VERTICAL COLLISIONS WITH MAP
.CHKVERT1   ADD.L   #32,A1
            CMPI.B  #1,(A1)
            BEQ     .COLBOT
            
.CHKVERT2   SUB.L   #32,A4
            CMPI.B  #1,(A4)
            BEQ     .COLTOP
            BRA     .DONE
            
            
            ; RIGTH SIDE COLLISION WITH MAP
.COLRGT     CMP.W   #0,D4
            BNE     .CHKHORIZ2 
            CMPI.W  #0,4(A0)
            BMI     .CHKHORIZ2
            MOVE.W  (A0),D0
            
            CMPI.W  #0,6(A0)
            BMI     .ISMINUS1
            CMP.B   #1,(A1)
            BEQ     .CHKVERT1
            BRA     .ADD1
.ISMINUS1   CMP.B   #1,(A4)
            BEQ     .CHKVERT1
.ADD1       ADD.W   6(A0),D1
            JSR     VERT
            BRA     .CHKVERT1
            
            ; LEFT SIDE COLLISION WITH MAP
.COLLFT     CMP.W   #0,D4
            BNE     .CHKVERT1
            CMPI.W   #0,4(A0)
            BPL     .CHKVERT1
            MOVE.W  (A0),D0
            
            CMPI.W  #0,6(A0)
            BMI     .ISMINUS2
            CMP.B   #1,(A1)
            BEQ     .CHKVERT1
            BRA     .ADD2
.ISMINUS2   CMP.B   #1,(A4)
            BEQ     .CHKVERT1
.ADD2       ADD.W   6(A0),D1
            JSR     VERT
            BRA     .CHKVERT1
            
            ; BOTTOM COLLISION WITH MAP
.COLBOT     CMP.W   #1,D4
            BNE     .CHKVERT2   
            CMPI.W  #0,6(A0)
            BMI     .CHKVERT2   
            MOVE.W  2(A0),D1
            
            CMPI.W  #0,4(A0)
            BMI     .ISMINUS3
            CMP.B   #1,(A3)
            BEQ     .DONE
            BRA     .ADD3
.ISMINUS3   CMP.B   #1,(A2)
            BEQ     .DONE
.ADD3       ADD.W   4(A0),D0
            JSR     HORIZ
            BRA     .DONE  
            
            ;TOP COLLISION WITH MAP
.COLTOP     CMP.W   #1,D4
            BNE     .DONE
            CMPI.W  #0,6(A0)
            BPL     .DONE
            MOVE.W  2(A0),D1
            
            CMPI.W  #0,4(A0)
            BMI     .ISMINUS4
            CMP.B   #1,(A3)
            BEQ     .DONE
            BRA     .ADD4
.ISMINUS4   CMP.B   #1,(A2)
            BEQ     .DONE
.ADD4       ADD.W   4(A0),D0
            JSR     HORIZ
            BRA     .DONE

            ; STORE POSITION AND RESTORE GHOVEL'S
.DONE       MOVE.W  #GHOSPEED,4(A0)
            MOVE.W  #GHOSPEED,6(A0)
            MOVE.W  D0,(A0)
            MOVE.W  D1,2(A0)
            
            MOVEM.L (A7)+,D0-D7/A0-A6
            
            RTS
            
; ----------------------------------------------------------
HORIZ
; CHECK WHICH HAS TO BE THE GHOST'S POSITION HORIZONTALLY
; INPUT     : A0 -> POINTER TO THE INSTANCE VARIABLES
; OUTPUT    : NONE
; MODIFIES  : NONE 
; ----------------------------------------------------------
            CMP.W   #0,4(A0)
            BGT     .POS
            MOVE.W  #1,8(A0)
            BRA     .SKIP
.POS        MOVE.W  #3,8(A0)
.SKIP       RTS

; ----------------------------------------------------------
VERT
; CHECK WHICH HAS TO BE THE GHOST'S POSITION VERTICALLY
; INPUT     : A0 -> POINTER TO THE INSTANCE VARIABLES
; OUTPUT    : NONE
; MODIFIES  : NONE 
; ---------------------------------------------------------- 
            CMP.W   #0,6(A0)
            BGT     .POS2
            MOVE.W  #2,8(A0)
            BRA     .SKIP2
.POS2       MOVE.W  #4,8(A0)
.SKIP2      RTS      

; ----------------------------------------------------------
GHOPLOT
; PLOT GHOSTS.
; INPUT     : A0 -> POINTER TO THE INSTANCE VARIABLES
; OUTPUT    : NONE
; MODIFIES  : NONE 
; ----------------------------------------------------------
            MOVEM.L D0-D7/A0-A4,-(A7)

            ; FIND GHOST'S COLOUR
            LEA.L   .COLOURS,A3
            MOVE.W  10(A0),D0
            ASL.B   #2,D0
            AND.L   #$FF,D0
            MOVE.L  (A3,D0),A1

            ; FIND GHOST POSITION
            LEA.L   .POSITIONS,A4
            MOVE.W  8(A0),D0
            SUBQ.B  #1,D0
            ASL.B   #2,D0
            AND.L   #$FF,D0
            MOVE.L  (A4,D0),A2
            
            MOVE.W  (A0),D4
            SUB.W   #GHORAD,D4
            MOVE.W  2(A0),D2
            SUB.W   #GHORAD,D2        
            
            MOVE.W #13,D6           
.DRWINGY    
            ADDQ.W  #1,D2
            MOVE.W (A0),D4
            SUB.W   #GHORAD,D4
            MOVE.W  #13,D5
       
.DRWINGX    MOVE.B  (A2)+,D3
            BEQ     .NEXT
            SUBQ.B  #1,D3
            ASL.B   #2,D3
            AND.L   #$FF,D3
            
            ; SET PEN COLOR
            MOVE.B  #80,D0
            MOVE.L  (A1,D3),D1
            TRAP    #15
            
            ; DEFINE DRAWING COORDINATES
            MOVE.B  #82,D0
            MOVE.W  D4,D1
            TRAP    #15
            
.NEXT       ADDQ.W  #1,D4
                    
            DBRA D5,.DRWINGX
            DBRA D6,.DRWINGY
            
            MOVEM.L (A7)+,D0-D7/A0-A4
            
            RTS

.COLOURS    DC.L .RED,.PINK,.BLUE,.YELLOW

.POSITIONS  DC.L .GHOLEFT,.GHOUP,.GHORIGHT,.GHODOWN

.RED        DC.L $00241CED, $00CC483F, $00FFFFFF
.PINK	    DC.L $009B6FF2, $00CC483F, $00FFFFFF
.BLUE	    DC.L $00C8E61E, $00CC483F, $00FFFFFF
.YELLOW     DC.L $000ECBFF, $00CC483F, $00FFFFFF
            
.GHOLEFT:	DC.B 0,0,0,0,0,1,1,1,1,0,0,0,0,0
 		    DC.B 0,0,0,1,1,1,1,1,1,1,1,0,0,0
 		    DC.B 0,0,1,1,1,1,1,1,1,1,1,1,0,0
 		    DC.B 0,1,3,3,1,1,1,1,3,3,1,1,1,0
 	    	DC.B 0,3,3,3,3,1,1,3,3,3,3,1,1,0
 	    	DC.B 0,2,2,3,3,1,1,2,2,3,3,1,1,0
 	    	DC.B 1,2,2,3,3,1,1,2,2,3,3,1,1,1
 	    	DC.B 1,1,3,3,1,1,1,1,3,3,1,1,1,1
 	    	DC.B 1,1,1,1,1,1,1,1,1,1,1,1,1,1
 	    	DC.B 1,1,1,1,1,1,1,1,1,1,1,1,1,1
 	    	DC.B 1,1,1,1,1,1,1,1,1,1,1,1,1,1
 	    	DC.B 1,1,1,1,1,1,1,1,1,1,1,1,1,1
 	    	DC.B 1,1,0,1,1,1,0,0,1,1,1,0,1,1	
	    	DC.B 1,0,0,0,1,1,0,0,1,1,0,0,0,1

.GHORIGHT:	DC.B 0,0,0,0,0,1,1,1,1,0,0,0,0,0
            DC.B 0,0,0,1,1,1,1,1,1,1,1,0,0,0
            DC.B 0,0,1,1,1,1,1,1,1,1,1,1,0,0
            DC.B 0,1,1,1,3,3,1,1,1,1,3,3,1,0
            DC.B 0,1,1,3,3,3,3,1,1,3,3,3,3,0
            DC.B 0,1,1,3,3,2,2,1,1,3,3,2,2,0
            DC.B 1,1,1,3,3,2,2,1,1,3,3,2,2,1
            DC.B 1,1,1,1,3,3,1,1,1,1,3,3,1,1
            DC.B 1,1,1,1,1,1,1,1,1,1,1,1,1,1
            DC.B 1,1,1,1,1,1,1,1,1,1,1,1,1,1
            DC.B 1,1,1,1,1,1,1,1,1,1,1,1,1,1
            DC.B 1,1,1,1,1,1,1,1,1,1,1,1,1,1
            DC.B 1,1,0,1,1,1,0,0,1,1,1,0,1,1
            DC.B 1,0,0,0,1,1,0,0,1,1,0,0,0,1

.GHOUP:		DC.B 0,0,0,0,0,1,1,1,1,0,0,0,0,0
		    DC.B 0,0,0,2,2,1,1,1,1,2,2,0,0,0
	    	DC.B 0,0,3,2,2,3,1,1,3,2,2,3,0,0
 	       	DC.B 0,1,3,3,3,3,1,1,3,3,3,3,1,0
 	      	DC.B 0,1,3,3,3,3,1,1,3,3,3,3,1,0
 	    	DC.B 0,1,1,3,3,1,1,1,1,3,3,1,1,0
 	    	DC.B 1,1,1,1,1,1,1,1,1,1,1,1,1,1
 	    	DC.B 1,1,1,1,1,1,1,1,1,1,1,1,1,1
 	    	DC.B 1,1,1,1,1,1,1,1,1,1,1,1,1,1
 	    	DC.B 1,1,1,1,1,1,1,1,1,1,1,1,1,1
 	    	DC.B 1,1,1,1,1,1,1,1,1,1,1,1,1,1
 	    	DC.B 1,1,1,1,1,1,1,1,1,1,1,1,1,1
 	    	DC.B 1,1,0,1,1,1,0,0,1,1,1,0,1,1
 	    	DC.B 1,0,0,0,1,1,0,0,1,1,0,0,0,1


.GHODOWN:	DC.B 0,0,0,0,0,1,1,1,1,0,0,0,0,0
 		    DC.B 0,0,0,1,1,1,1,1,1,1,1,0,0,0
 	    	DC.B 0,0,1,1,1,1,1,1,1,1,1,1,0,0
 		    DC.B 0,1,1,1,1,1,1,1,1,1,1,1,1,0
 		    DC.B 0,1,1,3,3,1,1,1,1,3,3,1,1,0
 		    DC.B 0,1,3,3,3,3,1,1,3,3,3,3,1,0
 		    DC.B 1,1,3,3,3,3,1,1,3,3,3,3,1,1
 	    	DC.B 1,1,3,2,2,3,1,1,3,2,2,3,1,1
 	    	DC.B 1,1,1,2,2,1,1,1,1,2,2,1,1,1
 	    	DC.B 1,1,1,1,1,1,1,1,1,1,1,1,1,1
 		    DC.B 1,1,1,1,1,1,1,1,1,1,1,1,1,1
	    	DC.B 1,1,1,1,1,1,1,1,1,1,1,1,1,1
 	    	DC.B 1,1,0,1,1,1,0,0,1,1,1,0,1,1
 	    	DC.B 1,0,0,0,1,1,0,0,1,1,0,0,0,1


















*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
