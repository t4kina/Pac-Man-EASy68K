*-----------------------------------------------------------
* PACMAN MANAGEMENT
*-----------------------------------------------------------

; ----------------------------------------------------------
PACINIT
; INITIALIZE PACMAN.
; INPUT     : NONE
; OUTPUT    : NONE
; MODIFIES  : NONE 
; ----------------------------------------------------------
            MOVE.W  D7,-(A7)  
            
            MOVE.W  #296,(PACPOSX)
            MOVE.W  #264,(PACPOSY)
            MOVE.W  #PACSPEED,(PACVELX)
            MOVE.W  #PACSPEED,(PACVELY)
            MOVE.W  #0,(PACMODE)
            MOVE.B  #SNDBEG,D7
            TRAP    #SNDPLTN 
            
            MOVE.W  (A7)+,D7
            RTS
            
; ----------------------------------------------------------
PACUPD
; UPDATES PACMAN.
; INPUT     : NONE
; OUTPUT    : NONE
; MODIFIES  : NONE 
; ----------------------------------------------------------
            
            MOVEM.L D0-D7/A0-A5,-(A7)
            CLR.L   D2
            CLR.L   D3
            
            ; UPDATE PACMAN COORDINATES
            ; PACMAN ONLY CAN MOVE IF ITS POSITION ON X AND Y IS 16 MULTIPLE
            ;
            ; CHECK IF PACPOSY-8 IS 16 MULTIPLE
            MOVE.W  (PACPOSX),D0
            MOVE.W  (PACPOSY),D1
            MOVE.W  D1,D3
            SUBQ.W  #8,D3
            DIVU.W  #SQUDIM,D3
            LSR.L   #8,D3
            LSR.L   #8,D3
            CMP.W   #0,D3
            ; JUMP THE CODE TO DETECT AN HORIZONTAL KEY PRESSED IF IT ISN'T 16 MULTIPLE
            BNE     .CHKY
            
            ; D2 IS A BOOLEAN THAT INDICATES IF A HORIZONTAL KEY IS
            ; ALREADY PRESSED TO AVOID THE DIAGONAL MOVEMENT OF PACMAN
            BTST.B  #0,(KBDVAL)
            BEQ     .CHKRIGHT
            SUB.W   (PACVELX),D0
            MOVE.W  #0,(PACMODE)
            MOVE.W  #1,D2
.CHKRIGHT   BTST.B  #2,(KBDVAL)
            BEQ     .CHKY
            ADD.W   (PACVELX),D0
            MOVE.W  #2,(PACMODE)
            MOVE.W  #1,D2
            
            ; CHECK IF PACPOSX-8 IS 16 MULTIPLE
.CHKY       MOVE.W  D0,D3
            SUBQ.W  #8,D3
            DIVU.W  #SQUDIM,D3
            LSR.L   #8,D3
            LSR.L   #8,D3
            CMP.W   #0,D3
            ; JUMP THE CODE TO DETECT A VERTICAL KEY PRESSED IF IT ISN'T 16 MULTIPLE
            BNE     .CONT
            
            CMP.W   #0,D2
            BNE     .CONT
            BTST.B  #1,(KBDVAL)
            BEQ     .CHKDWN
            SUB.W   (PACVELY),D1
            MOVE.W  #1,(PACMODE)
.CHKDWN     BTST.B  #3,(KBDVAL)
            BEQ     .CONT
            ADD.W   (PACVELY),D1
            MOVE.W  #3,(PACMODE)
            
            ; CHECK WHERE PACMAN IS IN THE MAP TO PROGRAM COLLISIONS. WE'LL HAVE THE
            ; COORDINATES OF FOUR POINTS OF THE PACMAN'S BOUNDING BOX TO CHECK COLLISIONS
.CONT       LEA.L   MAPA,A0
                
            ; FIRST, CHECK THE CENTRAL POINT
            MOVE.W  D0,D2
            MOVE.W  D1,D3
            LSR.W   #4,D2
            SUBQ.W  #3,D2
            LSR.W   #4,D3
            SUBQ.W  #3,D3
            LSL.W   #5,D3
            ADD.W   D2,D3
            MOVEA.L A0,A5
            ADD.L   D3,A5
            
            ; NOW WE CHECK THE OTHER POINTS
            MOVE.W  D0,D2
            MOVE.W  D0,D4
            SUB.W   #9,D4
            MOVE.W  D0,D5
            ADDQ.W  #8,D5
            MOVE.W  D1,D3
            MOVE.W  D1,D6
            SUB.W   #9,D6
            MOVE.W  D1,D7
            ADDQ.W  #8,D7
            
            ; HIGHER POINT
            LSR.W   #4,D2
            SUBQ.W  #3,D2
            LSR.W   #4,D6
            SUBQ.W  #3,D6
            LSL.W   #5,D6
            ADD.W   D2,D6
            MOVEA.L A0,A1
            ADD.L   D6,A1
            
            ; RIGHT POINT
            LSR.W   #4,D5
            SUBQ.W  #3,D5
            LSR.W   #4,D3
            SUBQ.W  #3,D3
            LSL.W   #5,D3
            ADD.W   D3,D5
            MOVEA.L A0,A2
            ADD.L   D5,A2
            
            ; LEFT POINT
            LSR.W   #4,D4
            SUBQ.W  #3,D4
            ADD.W   D3,D4
            MOVEA.L A0,A3
            ADD.L   D4,A3
            
            ; LOWER POINT
            LSR.W   #4,D7
            SUBQ.W  #3,D7
            LSL.W   #5,D7
            ADD.W   D2,D7
            MOVEA.L A0,A4
            ADD.L   D7,A4
            
            ; CHECK IF PACMAN EATS A POINT OF THE MAP
            CMP.B   #0,(A5)
            BNE     .NEXTCOL
            MOVE.B  #SNDEAT,D7
            TRAP    #SNDPLTN
            MOVE.B  #2,(A5)
            ADD.W   #10,(SCORE)
            CMP.W   #POINTNUM*10,(SCORE)
            BNE     .NEXTCOL
            MOVE.W  #3,(STANEXT)
            
            ; CHECK HORIZONTAL COLLISIONS WITH MAP
.NEXTCOL    ADDQ.L  #1,A3
            CMPI.B  #1,(A3)
            BEQ     .COLRGT
            
            SUBQ.L  #1,A2
            CMPI.B  #1,(A2)
            BEQ     .COLLFT
            
            ; CHECK VERTICAL COLLISIONS WITH MAP
.CHKVERT    ADD.L   #32,A1
            CMPI.B  #1,(A1)
            BEQ     .COLBOT
            
            SUB.L   #32,A4
            CMPI.B  #1,(A4)
            BEQ     .COLTOP
            BRA     .DONE
            
            
            ; RIGTH SIDE COLLISION WITH MAP
.COLRGT     BTST.B  #2,(KBDVAL)
            BEQ     .CHKVERT
            MOVE.W  (PACPOSX),D0
            BRA     .CHKVERT
            
            ; LEFT SIDE COLLISION WITH MAP
.COLLFT     BTST.B  #0,(KBDVAL)
            BEQ     .CHKVERT
            MOVE.W  (PACPOSX),D0
            BRA     .CHKVERT
            
            ; BOTTOM COLLISION WITH MAP
.COLBOT     BTST.B  #3,(KBDVAL)
            BEQ     .DONE
            MOVE.W  (PACPOSY),D1
            BRA     .DONE
            
            ;TOP COLLISION WITH MAP
.COLTOP     BTST.B  #1,(KBDVAL)
            BEQ     .DONE
            MOVE.W  (PACPOSY),D1
            BRA     .DONE

            ; STORE POSITION
.DONE       MOVE.W  D0,(PACPOSX)
            MOVE.W  D1,(PACPOSY)
            
            MOVEM.L (A7)+,D0-D7/A0-A5
            
            RTS
                     
; ----------------------------------------------------------
PACPLOT
; PLOT PACMAN.
; INPUT     : NONE
; OUTPUT    : NONE
; MODIFIES  : NONE 
; ----------------------------------------------------------
            
            MOVEM.L D0-D7/A0-A2,-(A7)

            LEA.L   .PACDIR,A2
            MOVE.W  (PACMODE),D0
            ASL.B   #2,D0
            AND.L   #$FF,D0
            MOVE.L  (A2,D0),A0
            LEA.L   .COLOUR, A1
            MOVE.W  (PACPOSX),D4
            SUB.W   #PACRAD,D4
            MOVE.W  (PACPOSY),D2
            SUB.W   #PACRAD,D2        
            
            MOVE.W #13,D6           
.DRWINGY    
            ADDQ.W #1,D2
            MOVE.W (PACPOSX),D4
            SUB.W   #PACRAD,D4
            MOVE.W #13,D5
       
.DRWINGX    MOVE.B (A0)+,D3
            BEQ .NEXT
            SUBQ.B #1,D3
            ASL.B #2,D3
            AND.L #$FF,D3
            
            ; SET PEN COLOR
            MOVE.B  #80,D0
            MOVE.L  (A1,D3),D1
            ;MOVE.L  #PACPCOL,D1
            TRAP    #15
            
            ; DEFINE DRAWING COORDINATES
            MOVE.B  #82,D0
            MOVE.W  D4,D1
            TRAP    #15
            
.NEXT       ADDQ.W  #1,D4
                    
            DBRA D5,.DRWINGX
            DBRA D6,.DRWINGY
            
            MOVEM.L (A7)+,D0-D7/A0-A2
            
            RTS


.COLOUR:	DC.L $0000F2FF, $00000000

.PACDIR:    DC.L .PACLEFT,.PACUP,.PACRIGHT,.PACDOWN

.PACLEFT:	DC.B 0,0,0,1,1,1,1,1,1,0,0,0,0,0
 		    DC.B 0,1,1,1,1,1,1,1,1,1,1,0,0,0
		    DC.B 1,1,1,1,1,2,2,1,1,1,1,1,0,0
 		    DC.B 1,1,1,1,1,2,2,1,1,1,1,1,1,0
 		    DC.B 0,0,1,1,1,1,1,1,1,1,1,1,1,0
 		    DC.B 0,0,0,0,0,1,1,1,1,1,1,1,1,1
 		    DC.B 0,0,0,0,0,0,0,1,1,1,1,1,1,1
 		    DC.B 0,0,0,0,0,0,0,1,1,1,1,1,1,1
 		    DC.B 0,0,0,0,0,1,1,1,1,1,1,1,1,1
 		    DC.B 0,0,1,1,1,1,1,1,1,1,1,1,1,0
 		    DC.B 1,1,1,1,1,1,1,1,1,1,1,1,1,0
 		    DC.B 1,1,1,1,1,1,1,1,1,1,1,1,0,0
 		    DC.B 0,1,1,1,1,1,1,1,1,1,1,0,0,0
 		    DC.B 0,0,0,1,1,1,1,1,1,0,0,0,0,0
 		    
.PACRIGHT:	DC.B 0,0,0,0,0,1,1,1,1,1,1,0,0,0
		    DC.B 0,0,0,1,1,1,1,1,1,1,1,1,1,0
		    DC.B 0,0,1,1,1,1,1,2,2,1,1,1,1,1
		    DC.B 0,1,1,1,1,1,1,2,2,1,1,1,1,1
		    DC.B 0,1,1,1,1,1,1,1,1,1,1,1,0,0
		    DC.B 1,1,1,1,1,1,1,1,1,0,0,0,0,0
		    DC.B 1,1,1,1,1,1,1,0,0,0,0,0,0,0
	    	DC.B 1,1,1,1,1,1,1,0,0,0,0,0,0,0
    		DC.B 1,1,1,1,1,1,1,1,1,0,0,0,0,0
    		DC.B 0,1,1,1,1,1,1,1,1,1,1,1,0,0
    		DC.B 0,1,1,1,1,1,1,1,1,1,1,1,1,1
    		DC.B 0,0,1,1,1,1,1,1,1,1,1,1,1,1
	    	DC.B 0,0,0,1,1,1,1,1,1,1,1,1,1,0
	    	DC.B 0,0,0,0,0,1,1,1,1,1,1,0,0,0

.PACUP:		DC.B 0,0,1,1,0,0,0,0,0,0,1,1,0,0
 		    DC.B 0,1,1,1,0,0,0,0,0,0,1,1,1,0
 	    	DC.B 0,1,1,1,1,0,0,0,0,1,1,1,1,0
 	    	DC.B 1,1,1,1,1,0,0,0,0,1,1,1,1,1
    		DC.B 1,1,1,1,1,0,0,0,0,1,1,1,1,1
 	    	DC.B 1,1,2,2,1,1,0,0,1,1,1,1,1,1
    		DC.B 1,1,2,2,1,1,0,0,1,1,1,1,1,1
 	    	DC.B 1,1,1,1,1,1,1,1,1,1,1,1,1,1
    		DC.B 1,1,1,1,1,1,1,1,1,1,1,1,1,1
    		DC.B 0,1,1,1,1,1,1,1,1,1,1,1,1,0
 	    	DC.B 0,1,1,1,1,1,1,1,1,1,1,1,1,0
    		DC.B 0,0,1,1,1,1,1,1,1,1,1,1,0,0
    		DC.B 0,0,0,1,1,1,1,1,1,1,1,0,0,0
 	    	DC.B 0,0,0,0,0,1,1,1,1,0,0,0,0,0

.PACDOWN:	DC.B 0,0,0,0,0,1,1,1,1,0,0,0,0,0
 	    	DC.B 0,0,0,1,1,1,1,1,1,1,1,0,0,0
 	    	DC.B 0,0,1,1,1,1,1,1,1,1,1,1,0,0
 	    	DC.B 0,1,1,1,1,1,1,1,1,1,1,1,1,0
 	    	DC.B 0,1,1,1,1,1,1,1,1,1,1,1,1,0
    		DC.B 1,1,1,1,1,1,1,1,1,1,1,1,1,1
    		DC.B 1,1,1,1,1,1,1,1,1,1,1,1,1,1
    		DC.B 1,1,1,1,1,1,0,0,1,1,2,2,1,1
    		DC.B 1,1,1,1,1,1,0,0,1,1,2,2,1,1
 	    	DC.B 1,1,1,1,1,0,0,0,0,1,1,1,1,1
 	    	DC.B 1,1,1,1,1,0,0,0,0,1,1,1,1,1
 	    	DC.B 0,1,1,1,1,0,0,0,0,1,1,1,1,0
 	    	DC.B 0,1,1,1,0,0,0,0,0,0,1,1,1,0
 	    	DC.B 0,0,1,1,0,0,0,0,0,0,1,1,0,0






















*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
