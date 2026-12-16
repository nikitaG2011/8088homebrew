DELAY_500ms:
    PUSH	CX
    MOV		CX, 		25000       ; [4 T-states] Initialize 16-bit loop counter

DELAY_LOOP:
    NOP                 ; [3 T-states] No operation padding
    LOOP	DELAY_LOOP     ; [17 T-states if jump / 5 T-states if fall-through]
    POP		CX 
    RET   

 
UART_INIT:
	push ax
	
	mov al, 0x00
	out uart_status, al
	
	mov al, 0x1E
	out uart_ctrl, al
	
	mov al, 0x02
	out uart_cmd, al
	
	pop ax
	
	ret
	
PUT_CHAR:
	OUT uart_data, al
	CALL UART_WAIT
	RET
	
GETCH:
.WAIT_RX:
	IN		al,	uart_status
	TEST	al,	0x08
	JZ		.WAIT_RX
	
	IN		al,	uart_data
	RET
	
UART_WAIT:
	PUSH CX
    MOV CX, 350

.delay:
    LOOP .delay

    POP CX
    RET