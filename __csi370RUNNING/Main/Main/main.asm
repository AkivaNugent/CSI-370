; Akiva Nugent                     ; comment of my name ("Akiva Nugent")
; CSI-370 Assignment 5             ; comment of the class/assignment ("CSI-370 Assignment 5")
								   ; blank line :)
extrn ExitProcess : proc           ; external windows function
								   ; blank line :)
.DATA                              ; data section of the code


.CODE
_main PROC                         ; main procedure
  
xor rsi, rsi
lea rdi, 10000h
mov rcx, 2147483647 

rep movsb

xor rcx, rcx                       ; sets rcx to 0
call ExitProcess                   ; call exit program
_main ENDP                         ; end of main proc
END                                ; end of program
 