*-----------------------------------------------------------
* Title      : PAC-MAN
* Written by : MARC NAVARRO AMENGUAL & PAU MONSERRAT LLABRÉS
*-----------------------------------------------------------
        ORG    $1000
    
        INCLUDE "CONST.X68"
        INCLUDE "SYSCONST.X68"
        INCLUDE "LIB/DMMCONST.X68"
        INCLUDE "LIB/UTLCONST.X68"
        INCLUDE "LIB/DMMCODE.X68"
        INCLUDE "SYSTEM.X68"
        INCLUDE "LIB/AGLCODE.X68"
        INCLUDE "LIB/UTLCODE.X68"
        INCLUDE "PACMAN.X68"
        INCLUDE "GHOST.X68"
        INCLUDE "SCORE.X68"
        INCLUDE "MAP.X68"
        INCLUDE "FRCOUNT.X68"
        INCLUDE "GAME.X68"
        INCLUDE "INTRO.X68"
        INCLUDE "INSTRUCTIONS.X68"
        INCLUDE "WIN.X68"
        INCLUDE "GOVER.X68"
        INCLUDE "STATES.X68"
    
    
START: 

; --- INITIALIZATION ---------------------------------------

        ORI.W   #$0700,SR
        JSR     SYSINIT
        JSR     UTLINIT
        JSR     STAINIT
        
.LOOP

; --- UPDATE -----------------------------------------------

; READ INPUT DEVICES
    
        TRAP    #KBDUPTN
     
; UPDATE GAME LOGIC

        JSR     STAUPD

; --- SYNC -------------------------------------------------
        
.WINT   TST.B   (SCRINTCT)
        BEQ     .WINT
        ADDQ.B  #1,(TOTALFR)
        CLR.B   (SCRINTCT)

; --- PLOT -------------------------------------------------
        JSR     STAPLOT
    
        TRAP    #SCRUPTN

        BRA     .LOOP

        SIMHALT
    
        INCLUDE "VARS.X68"
        INCLUDE "LIB/UTLVARS.X68"
        INCLUDE "SYSVARS.X68"
        INCLUDE "LIB/DMMVARS.X68"

        END    START























*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
