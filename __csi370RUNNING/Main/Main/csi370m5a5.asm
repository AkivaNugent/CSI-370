; Akiva Nugent                     ; comment of my name ("Akiva Nugent")
; CSI-370 Assignment 5             ; comment of the class/assignment ("CSI-370 Assignment 5")
								   ; blank line :)
extrn ExitProcess : proc           ; external windows function
								   ; blank line :)
.DATA                              ; data section of the code

;pinTEST WORD 3, 1, 7, 2           ; makes a WORD array (VALID -lower bounds)
;pinTEST WORD 4, 2, 8, 3           ; makes a WORD array (VALID -middle)
pinTEST WORD 6, 4, 9, 5           ; makes a WORD array (VALID -upper bounds)
;pinTEST WORD 0, 1, 7, 2           ; makes a WORD array (FAIL pos.1  low)
;pinTEST WORD 3, 0, 7, 2           ; makes a WORD array (FAIL pos.2  low)
;pinTEST WORD 3, 1, 0, 2           ; makes a WORD array (FAIL pos.3  low)
;pinTEST WORD 3, 1, 7, 0           ; makes a WORD array (FAIL pos.4  low)
;pinTEST WORD 10, 1, 7, 2          ; makes a WORD array (FAIL pos.1 high)
;pinTEST WORD 3, 10, 7, 2          ; makes a WORD array (FAIL pos.2 high)
;pinTEST WORD 3, 1, 10, 2          ; makes a WORD array (FAIL pos.3 high)
;pinTEST WORD 3, 1, 7, 10          ; makes a WORD array (FAIL pos.4 high)

 rangeMIN WORD 3, 1, 7, 2          ; makes a WORD array with all of the minimum acceptable values for each position
 rangeMAX WORD 6, 4, 9, 5          ; makes a WORD array with all of the maximum acceptable values for each position

 isValid WORD ?                    ; flag for the result
 failPos WORD 1                    ; NOT REQUIRED - marker for failing pin number. 

.CODE
_main PROC                         ; main procedure

	mov ecx, 4                     ; sets number of iterations to work through (length of pin)
	lea rdx, pinTEST               ; loads position 0 of array into register
	lea rsi, rangeMin              ; loads position 0 of array into register
	lea rdi, rangeMax              ; loads position 0 of array into register

verificationLoop:                  ; label for the begining of our verification loop
	mov ax, [rdx]                  ; loads value of array pos into ax
	mov bx, [rsi]                  ; loads value of array pos into bx

	cmp ax, bx                     ; compares ax and bx
	jl invalidPin                  ; if we fail, eject/ jump to failure label

	mov bx, [rdi]                  ; moves value of array pos into bx

	cmp ax, bx                     ; compares ax and bx
	jg invalidPin                  ; if we fail, eject/ jump to failure label

	add rdx, 2                     ; move the distance of a word up to the next element
	add rsi, 2                     ; move the distance of a word up to the next element
	add rdi, 2                     ; move the distance of a word up to the next element
	add failPos, 1                 ; increment our counter to see where we are failing easily
	loop verificationLoop          ; loop back to our label above and decrement rcx

	mov isValid, 1                 ; sets isValid to the positive answer
	mov failPos, -1                ; sets failPos to a number that indicates success.
	jmp FINALE                     ; jumps out of our logic to the end

invalidPin:                        ; label for failing to match pins
	mov isValid, 0                 ; sets isValid to the negative answer

FINALE:                            ; label for a stopping point      


xor rcx, rcx                       ; sets rcx to 0
call ExitProcess                   ; call exit program
_main ENDP                         ; end of main proc
END                                ; end of program
 