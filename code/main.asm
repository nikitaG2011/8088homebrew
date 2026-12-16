; main.asm

BITS 16
ORG 0x8000

uart_data		equ	0x0020
uart_status		equ	0x0021
uart_cmd		equ	0x0022
uart_ctrl		equ	0x0023

led_port	equ	0x0000

init:
    mov ax, 0x7000
    mov ss, ax
    xor sp, sp

    mov ax, cs
    mov ds, ax

    xor ax, ax
    mov es, ax
    mov di, 0x80 * 4
    mov ax, INT80
    stosw
    mov ax, cs
    stosw
	sti
	
	call UART_INIT

    
	
code:
	mov		al,			0xAA
	out 	led_port, 	al 
	
	mov		al,		'H'
	call PUT_CHAR
	
	mov		al,		'E'
	call PUT_CHAR
	
	mov		al,		'L'
	call PUT_CHAR
	
	mov		al,		'L'
	call PUT_CHAR
	
	mov		al,		'O'
	call PUT_CHAR
	
	
	HLT
	
	
;interrupt handler
INT80:
    iret



;include things here
%include "functions.asm"


    ; end of code space
    times 32752 - ($ - $$) db 0x90
reset_vector:
    jmp 0xF000:0x8000 ; Jump back to the 'start' label in main.asm
    times 16 - ($ - reset_vector) db 0 ; Final 16 bytes

