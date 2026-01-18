# Syntax Translation - MASM 64-bit (hopefully)

.data

; no bss in MASM

letter BYTE ?

r DWORD ?

s DWORD ?

t DWORD ?

x WORD ?

y WORD ?

z WORD ?

.code



_main PROC

mov BYTE PTR letter, 0x77

mov DWORD PTR r, 0x5

mov DWORD PTR s, 0x2

mov WORD PTR x, 0xa 

mov WORD PTR y, 0x4

mov AX, WORD PTR x

add AX, WORD PTR y

mov WORD PTR z, AX

mov AX, WORD PTR x

sub AX, WORD PTR y

mov WORD PTR z, ax

mov EDX, 0x0

mov EAX, DWORD PTR r

mov ECX, DWORD PTR s

div ECX

mov DWORD PTR t, EAX

mov EDX, 0x0

mov EAX, DWORD PTR r

mov ECX, DWORD PTR s

div ECX

mov DWORD PTR t, EDX

xor rcx, rcx

call ExitProcess

_main ENDP

END