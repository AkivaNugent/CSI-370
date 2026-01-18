; Akiva Nugent                     ; comment of my name ("Akiva Nugent")
; CSI-370 Assignment 4             ; comment of the class/assignment ("CSI-370 Assignment 4")
								   ; blank line :)
extrn ExitProcess : proc           ; external windows function
								   ; blank line :)
.DATA                              ; data section of the code

arrayNum WORD 5, 10, 15, 20        ; reserves 4 side-by-side memory addresses for our array with values 5, 10 , 15, 20
arrayPro DWORD 4 DUP (?)           ; same as above but not specific values (didnt see in book but StackOverflow)


.CODE                              ; code section of the code
_main PROC                         ; main procedure

mov eax, 8                         ; loads our multiplier into the A register
movzx ebx, WORD PTR [arrayNum]	   ; loads our first value into the B register (size enforcment with WORD PTR)
mul ebx                            ; multiples A and B registers
mov [arrayPro], eax                ; loads eax value into Product Array

mov eax, 8                         ; loads our multiplier into the A register (needs to be reset from first multiplication)
movzx ebx, WORD PTR [arrayNum + 2] ; loads our second value into the B register (size enforcment with WORD PTR)
mul ebx                            ; multiples A and B registers
mov [arrayPro + 4], eax            ; loads eax value into Product Array

movzx ebx, WORD PTR [arrayNum + 4] ; loads our third value into the B register (size enforcment with WORD PTR)
SHL ebx, 3						   ; shifts the bits to the left 3 spaces (multiplying by 2*2*2 = 8)
mov [arrayPro + 8], ebx            ; loads eax value into Product Array

movzx ebx, WORD PTR [arrayNum + 6] ; loads our fourth value into the B register (size enforcment with WORD PTR)
SHL ebx, 3                         ; shifts the bits to the left 3 spaces (multiplying by 2*2*2 = 8)
mov [arrayPro + 12], ebx           ; loads eax value into Product Array


xor rcx, rcx                       ; sets rcx to 0
call ExitProcess                   ; call exit program
_main ENDP                         ; end of main proc
END                                ; end of program
 