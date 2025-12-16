; PIC16F877A Configuration Bit Settings

; Assembly source line config statements

#include "p16f877a.inc"

; CONFIG
; __config 0x3F3A
 __CONFIG _FOSC_HS & _WDTE_OFF & _PWRTE_OFF & _BOREN_OFF & _LVP_OFF & _CPD_OFF & _WRT_OFF & _CP_OFF
; TODO INSERT CONFIG CODE HERE USING CONFIG BITS GENERATOR

 ;********************* DEFINICIÓN DE VARIABLES *************************
;Variables compartidas entre bancos
UDATA_SHR 0x70
A_VAL   RES 1
B_VAL  RES 1
C_VAL	RES 1
D_VAL	RES 1
temp

    
	
	
;Variables del banco 0 (no compartidas)
UDATA 0x20    
RES_VECT  CODE    0x0000            ; processor reset vector
    GOTO    SETUP                   ; go to beginning of program

    
    
; TODO ADD INTERRUPTS HERE IF USED

    
    
    
MAIN_PROG CODE                      ; let linker place main program

SETUP
;Programación de entradas y salidas 
BANKSEL TRISA
    ;Configuración puerto B como entradas para botones
    MOVLW   0xFF 
    MOVWF   TRISB
    ;COnfiguración puerto C como salidas para segmentos de display
    MOVLW   0x00 ;00000000
    MOVWF   TRISC 
BANKSEL PORTA
    

MAIN
;Programación código principal para funcionamiento LAB
    MOVFW PORTB ; Se copia puerto B en W
    SUBLW B'00000001' ;Se compara con el número binario de entrada para ver si son iguales
    BTFSC STATUS, 2 ;Si son iguales Z=1
    CALL NUM1 ;Se ejecuta cada caso correspondiente
    MOVFW PORTB
    SUBLW B'00000010'
    BTFSC STATUS, 2
    CALL NUM2
    MOVFW PORTB
    SUBLW B'00000011'
    BTFSC STATUS, 2
    CALL NUM3
    MOVFW PORTB
    SUBLW B'00000100'
    BTFSC STATUS, 2
    CALL NUM4
    MOVFW PORTB
    SUBLW B'00000101'
    BTFSC STATUS, 2
    CALL NUM5
    MOVFW PORTB
    SUBLW B'00000110'
    BTFSC STATUS, 2
    CALL NUM6
    MOVFW PORTB
    SUBLW B'00000111'
    BTFSC STATUS, 2
    CALL NUM7
    MOVFW PORTB
    SUBLW B'00001000'
    BTFSC STATUS, 2
    CALL NUM8
    MOVFW PORTB
    SUBLW B'00001001'
    BTFSC STATUS, 2
    CALL NUM9
    MOVFW PORTB
    SUBLW B'00001010'
    BTFSC STATUS, 2
    CALL NUM10
    MOVFW PORTB
    SUBLW B'00001011'
    BTFSC STATUS, 2
    CALL NUM11
    MOVFW PORTB
    SUBLW B'00001100'
    BTFSC STATUS, 2
    CALL NUM12
    MOVFW PORTB
    SUBLW B'00001101'
    BTFSC STATUS, 2
    CALL NUM13
    MOVFW PORTB
    SUBLW B'00001110'
    BTFSC STATUS, 2
    CALL NUM14
    MOVFW PORTB
    SUBLW B'00001111'
    BTFSC STATUS, 2
    CALL NUM15
    MOVFW PORTB
    SUBLW B'00000000'
    BTFSC STATUS, 2
    CALL NUM0

    
GOTO MAIN
   
    ;Casos de salida en display según entrada binaria
    ;Display ánodo común 
    NUM0
	MOVLW B'01000000'    ;En display se prende cada led con 0
	MOVWF PORTC
	RETURN
    NUM1
	MOVLW B'11111000'    
	MOVWF PORTC  
	RETURN
    NUM2
	MOVLW B'00100100'    
	MOVWF PORTC  
	RETURN
    NUM3
	MOVLW B'00110000'    
	MOVWF PORTC  
	RETURN
    NUM4
	MOVLW B'10011000'    
	MOVWF PORTC  
	RETURN
    NUM5
	MOVLW B'00010010'    
	MOVWF PORTC  
	RETURN
    NUM6
	MOVLW B'00000010'    
	MOVWF PORTC  
	RETURN
    NUM7
	MOVLW B'01111000'    
	MOVWF PORTC  
	RETURN
    NUM8
	MOVLW B'00000000'    
	MOVWF PORTC  
	RETURN
    NUM9
	MOVLW B'00010000'    
	MOVWF PORTC  
	RETURN
    NUM10
	MOVLW B'00001000'    
	MOVWF PORTC  
	RETURN
    NUM11
	MOVLW B'10000010'    
	MOVWF PORTC  
	RETURN
    NUM12
	MOVLW B'01000110'    
	MOVWF PORTC  
	RETURN
    NUM13
	MOVLW B'10100000'    
	MOVWF PORTC  
	RETURN
    NUM14
	MOVLW B'00000110'    
	MOVWF PORTC  
	RETURN
    NUM15
	MOVLW B'00001110'    
	MOVWF PORTC  
	RETURN



END