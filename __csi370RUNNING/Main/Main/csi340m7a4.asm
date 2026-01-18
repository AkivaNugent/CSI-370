; Akiva Nugent                     ; comment of my name ("Akiva Nugent")
; CSI-370 Assignment 8             ; comment of the class/assignment ("CSI-370 Assignment 8")
								   ; blank line :)
extrn ExitProcess : proc           ; external windows function
								   ; blank line :)

.DATA                              ; data section of the code

psw BYTE "20AssemblyRules20", 0    ; our initial passwor
pswLen EQU ($ - psw)               ; password length
pswEnc BYTE pswLen DUP(?) , 0      ; space of same length for the 'password Encoded'


.CODE                              ; code section of the code
_main PROC                         ; main procedure

lea rsi, psw                       ; addr in rsi for later grabbing
lea rdi, pswEnc                    ; addr in rdi for later placement
mov rcx, pswLen - 1                ; put length in for repitions

ceasarShift:                       ; place for us to jump back to
	lodsb                          ; load item into a register
	add rax, 4                     ; add (shift) by 4
	stosb                          ; move new value into our encoded array

	loop ceasarShift               ; loop for C elements


xor rcx, rcx                       ; sets rcx to 0
call ExitProcess                   ; call exit program
_main ENDP                         ; end of main proc
END                                ; end of program
 