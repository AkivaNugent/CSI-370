; Akiva Nugent                  ; comment of my name
; CSI-370 Assignment 3          ; comment of the class/assignment

extrn ExitProcess : proc        ; external windows function
								; blank line :)
.DATA                           ; data section of the code

a QWORD 1                       ; declares a with a value of 1 (we arent holding value in variables for the math, but for the sake of the presentation)
b QWORD 2                       ; declares b with a value of 2
c QWORD 3                       ; declares c with a value of 3
d QWORD 4                       ; declares d with a value of 4
ans QWORD ?                     ; declares ans with no specific value

msg BYTE "Your value is: ", 0   ; declares a byte string message

.CODE                           ; code section of the code

_main PROC                      ; main procedure
 mov rax, a                     ; loads value of a into rax (if we didnt have the variables, we would say "mov rax, 1")
 mov rbx, b                     ; loads value of b into rbx
 mov rcx, c                     ; loads value of c into rcx
 mov rdx, d                     ; loads value of d into rdx

 add rax, rbx                   ; adds the values of register rax and rbx
 add rcx, rdx                   ; adds the values of register rcx and rdx

 sub rax, rcx                   ; subtracts the value of rcx from rax

 mov ans, rax                   ; loads value of rax into ans - SOLLUTION IN ANS

xor rcx, rcx                    ; sets rcx to 0
call ExitProcess                ; call exit program
_main ENDP                      ; end of main proc
END                             ; end of program
