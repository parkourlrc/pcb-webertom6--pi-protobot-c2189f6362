#define __concatenate1(a,b) a##b
#define __concatenate(a,b) __concatenate1(a,b)
#define __lowByte(a) __concatenate(a,L)
#define __highByte(a) __concatenante(a,H)
; mov16FF SRC, DST
; Description :
; 	      Move 16 bit register SRC into 16 bit register DST
; Requirements :
; 	       Source Variables : <SRC>H <SRC>L <DST>H <DST>L

mov16ff MACRO SRC, DST
	movff SRC&L, DST&L
	movff SRC&H, DST&H
ENDM
	
; add16f MACRO OP1, OP2, DST
; Description :
;	16-bit addition : DST = OP1 + OP2
; Requirements :
; 	Variables : <OP1>H <OP1>L <OP2>H <OP2>L <DST>H <DST>L (1 byte !)

add16f MACRO OP1, OP2, DST
       movf OP1&L, 0, 0
       addwf OP2&L, 0, 0 ;result in W
       movwf DST&L, 0
       
       movf OP1&H, 0, 0
       addwfc OP2&H, 0, 0
       movwf DST&H, 0
ENDM

;sub16f OP1, OP2, DST
;Description : 
;	16-bit Substraction : DST = OP1 - OP2
; Requirements :
; 	Variables : <OP1>H <OP1>L <OP2>H <OP2>L <DST>H <DST>L (1 byte !)
sub16f MACRO OP1, OP2, DST
       movf OP2&L, 0, 0
       subwf OP1&L, 0, 0
       movwf DST&L, 0

       movf OP2&H, 0, 0
       subwfb OP1&H, 0, 0
       movwf DST&H,0 
ENDM	
       
       
       
       

; add16f with all arguments written
add16fl MACRO OP1H, OP1L, OP2H, OP2L, DSTH, DSTL
       movf OP1L, 0, 0
       addwf OP2L, 0, 0 ;result in W
       movwf DSTL, 0
       
       movf OP1H, 0, 0
       addwfc OP2H, 0, 0
       movwf DSTH, 0
ENDM

; modified signed muliply macro from the PIC18 datasheet, p96
mull_16f MACRO ARG1, ARG2, DST
       MOVF ARG1&L, 0, 0
       MULWF ARG2&L, 0 ; ARG1L * ARG2L -> PRODH:PRODL
       MOVFF PRODH, DST&1
       MOVFF PRODL, DST&0
       
       MOVF ARG1&H, 0, 0
       MULWF ARG2&H, 0 ; ARG1H * ARG2H -> PRODH:PRODL
       MOVFF PRODH, DST&3
       MOVFF PRODL, DST&2
       
       MOVF ARG1&L,0, 0
       MULWF ARG2&H, 0 ; ARG1L * ARG2H -> PRODH:PRODL
       MOVF PRODL, 0, 0
       ADDWF DST&1, 1, 0 ; Add cross
       MOVF PRODH, 0, 0 ; products
       ADDWFC DST&2, 1, 0
       CLRF WREG, 0
       ADDWFC DST&3, 1, 0
       
       MOVF ARG1&H, 0, 0
       MULWF ARG2&L, 0 ; ARG1H * ARG2L -> PRODH:PRODL
       MOVF PRODL, 0, 0
       ADDWF DST&1, 1, 0 ; Add cross
       MOVF PRODH, 0, 0 ; products
       ADDWFC DST&2, 1, 0
       CLRF WREG, 0
       ADDWFC DST&3, 1, 0
       
       BTFSS ARG2&H, 7, 0 ; ARG2H:ARG2L neg?
       ;BRA SIGN_ARG1 no, check ARG1
       goto $+12 ; (manual jump of 4 instructions)
       MOVF ARG1&L, 0, 0
       SUBWF DST&2, 1, 0
       MOVF ARG1&H, 0, 0
       SUBWFB DST&3, 1, 0
       
;SIGN_ARG1:
       BTFSS ARG1&H, 7, 0 ; ARG1H:ARG1L neg?
       ;BRA CONT_CODE ; no, done
       goto $+12 ; (manual jump of 4 instructions)
       MOVF ARG2&L, 0, 0 
       SUBWF DST&2, 1, 0
       MOVF ARG2&H, 0, 0
       SUBWFB DST&3, 1, 0
;CONT_CODE:
ENDM
       
; modified signed muliply macro with all arguments written
mull_16fl MACRO ARG1H, ARG1L, ARG2H, ARG2L, DST3, DST2, DST1, DST0
       MOVF ARG1L, 0, 0
       MULWF ARG2L, 0 ; ARG1L * ARG2L -> PRODH:PRODL
       MOVFF PRODH, DST1
       MOVFF PRODL, DST0
       
       MOVF ARG1H, 0, 0
       MULWF ARG2H, 0 ; ARG1H * ARG2H -> PRODH:PRODL
       MOVFF PRODH, DST3
       MOVFF PRODL, DST2
       
       MOVF ARG1L,0, 0
       MULWF ARG2H, 0 ; ARG1L * ARG2H -> PRODH:PRODL
       MOVF PRODL, 0, 0
       ADDWF DST1, 1, 0 ; Add cross
       MOVF PRODH, 0, 0 ; products
       ADDWFC DST2, 1, 0
       CLRF WREG, 0
       ADDWFC DST3, 1, 0
       
       MOVF ARG1H, 0, 0
       MULWF ARG2L, 0 ; ARG1H * ARG2L -> PRODH:PRODL
       MOVF PRODL, 0, 0
       ADDWF DST1, 1, 0 ; Add cross
       MOVF PRODH, 0, 0 ; products
       ADDWFC DST2, 1, 0
       CLRF WREG, 0
       ADDWFC DST3, 1, 0

       BTFSS ARG2H, 7, 0 ; ARG2H:ARG2L neg?
       ;BRA SIGN_ARG1 no, check ARG1
       goto $+12 ; (manual jump of 4 instructions)
       MOVF ARG1L, 0, 0
       SUBWF DST2, 1, 0
       MOVF ARG1H, 0, 0
       SUBWFB DST3, 1, 0
       
;SIGN_ARG1:
       BTFSS ARG1H, 7, 0 ; ARG1H:ARG1L neg?
       ;BRA CONT_CODE ; no, done
       goto $+12 ; (manual jump of 4 instructions)
       MOVF ARG2L, 0, 0 
       SUBWF DST2, 1, 0
       MOVF ARG2H, 0, 0
       SUBWFB DST3, 1, 0
;CONT_CODE:
ENDM       


shiftRight16 MACRO ARG ; right shift, with sign extension
 
       rrncf ARG&L, 1, 0
       rrncf ARG&H, 1, 0
       
       bcf ARG&L, 7, 0
       btfsc ARG&H, 7, 0 ; if 7th bit = 0, skip
       bsf ARG&L, 7, 0
       
       bcf ARG&H, 7, 0
       btfsc ARG&H, 6, 0 ; if 6th bit = 0, skip
       bsf ARG&H, 7, 0

ENDM       
 
       
  