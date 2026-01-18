; Akiva Nugent                     ; comment of my name ("Akiva Nugent")
; CSI-370 Assignment 10.2          ; comment of the class/assignment ("CSI-370 Assignment 10.2")
								   ; blank line :)
extrn ExitProcess        : proc
extrn MessageBoxA        : proc
extrn CreateFileA        : proc
extrn ReadFile           : proc
extrn WriteFile          : proc
extrn CloseHandle        : proc
extrn SetFileAttributesA : proc
extern GetLastError      : proc

.DATA ; ------------------------------------------------

srcFile  BYTE "readonly.txt", 0
destFile BYTE "rWCopy.txt", 0

srcHdl   QWORD ?
destHdl  QWORD ?

buffer   BYTE 1024 DUP(0)
bufSiz   QWORD 420

read     QWORD ?
write    QWORD ?

caption  BYTE "Assignment 10.2", 0
succMsg  BYTE "file's (hopefully) copied :)", 0



.CODE ; ------------------------------------------------
_main PROC

sub rsp, 10h
sub rsp, 18h
sub rsp, 20h


lea rcx, srcFile
mov rdx, 80000000h
xor r8, r8
xor r9, r9

mov QWORD PTR [rsp+48h-28h], 3
mov QWORD PTR [rsp+48h-20h], 80h
mov QWORD PTR [rsp+48h-18h], 0

call CreateFileA
mov srcHdl, rax


lea rcx, destFile
mov rdx, 40000000h
xor r8, r8
xor r9, r9

mov QWORD PTR [rsp+48h-28h], 2
mov QWORD PTR [rsp+48h-20h], 80h
mov QWORD PTR [rsp+48h-18h], 0

call CreateFileA
mov destHdl, rax


mov rcx, srcHdl
lea rdx, buffer
mov r8, bufSiz
lea r9, read

mov QWORD PTR [rsp+48h-28h], 0

call ReadFile

mov rax, read

mov rcx, destHdl
lea rdx, buffer
mov r8, rax
lea r9, write

mov QWORD PTR [rsp+48h-28h], 0

call WriteFile

mov rcx, srcHdl
call CloseHandle

mov rcx, destHdl
call CloseHandle

xor rcx, rcx
lea rdx, succMsg
lea r8, caption
xor r9, r9

call MessageBoxA

add rsp, 48h
xor rcx, rcx
call ExitProcess

_main ENDP
END