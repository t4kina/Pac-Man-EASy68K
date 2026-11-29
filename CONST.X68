*-----------------------------------------------------------
* GAME CONSTANTS
*-----------------------------------------------------------

; --- PACMAN RELATED CONSTANTS -----------------------------

PACRAD      EQU     7               ; PACMAN RADIUS
PACPCOL     EQU     $0000FFFF       ; PACMAN CONTOUR COLOR(BGR)   
PACFCOL     EQU     $0000FFFF       ; PACMAN FILL COLOR
PACSPEED    EQU     4               ; MAGNITUDE OF THE X AND Y VEL

; --- GHOSTS RELATED CONSTANTS ------------------------------

GHORAD      EQU     7               ; GHOSTS RADIUS
GHOPCOL     EQU     $FFFF0000       ; GHOSTS CONTOUR COLOR
GHOFCOL     EQU     $FFFF0000       ; GHOSTS FILL COLOR
GHOSPEED    EQU     2               ; MAGNITUDE OF THE X AND Y VEL

; --- SCOREBOARD RELATED CONSTANTS --------------------------

SCOFCOL     EQU     $00000000       ; TEXT BACKGROUND COLOR (BLACK)
SCOLINE1    EQU     $0101           ; FIRST TEXT LINE COORDINATES
SCOLINE2    EQU     $012E           ; SECOND TEXT LINE COORDINATES

; --- FRAME COUNTER RELATED CONSTANTS -----------------------

FRCFCOL      EQU     $00000000      ; TEXT BACKGROUND COLOR (BLACK)
FRCLINE1     EQU     $3600          ; FIRST TEXT LINE COORDINATES
FRCLINE2     EQU     $4200          ; SECOND TEXT LINE COORDINATES

; --- MAP RELATED CONSTANTS ---------------------------------

MAPPCOL     EQU     $00C00000       ; PAD CONTOUR COLOR
MAPFCOL     EQU     $00FF0000       ; PAD FILL COLOR
SQUNUMB     EQU     1023            ; NUMBER OF SQUARES OF THE MAP
LX          EQU     48              ; LEFT X COORDINATE OF THE FIRST SQUARE OF THE MAP
UY          EQU     48              ; UPPER Y COORDINATE OF THE FIRST SQUARE OF THE MAP
RX          EQU     64              ; RIGHT X COORDINATE OF THE FIRST SQUARE OF THE MAP
LY          EQU     64              ; LOWER Y COORDINATE OF THE FIRST SQUARE OF THE MAP
MAXLINE     EQU     560             ; COORDINATE OF THE MAXIMUM THAT X CAN GET IN ONE LINE OF THE MAP
SQUDIM      EQU     16              ; DIMENSION OF EACH SQUARE
POINTNUM    EQU     363             ; NUMBER OF POINTS IN THE MAP

; --- STATE RELATED CONSTANTS ------------------------------

STANONE     EQU     -1              ; NON-EXISTING STATE NUMBER
ISCMAXTIM   EQU     300             ; INTRO SCREEN WAITING CYCLES
INSMAXTIM   EQU     300             ; INSTRUCTIONS SCREEN WAITING CYCLES





















*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
