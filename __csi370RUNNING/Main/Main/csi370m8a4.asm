; Akiva Nugent                     ; comment of my name ("Akiva Nugent")
; CSI-370 Assignment 8             ; comment of the class/assignment ("CSI-370 Assignment 8")
								   ; blank line :)
extrn ExitProcess : proc           ; external windows function
								   ; blank line :)
.DATA                              ; data section of the code

vec2D REAL4 5.0, 5.0               ; our 2D vector
      REAL4 0.0, 0.0               ; padding out space between vectors
vec3D REAL4 10.0, 11.0, 12.0       ; our 3D vector
      REAL4 0.0                    ; more padding 

scl2D REAL4 ?, ?                   ; our scaled 2D vector  &scl2D,2  -- Should be (.707, .707, .707)
      REAL4 0.0
scl3D REAL4 ?, ?, ?                ; our Scaled 3D vector  &scl3D,3  -- Should be (.523, .575, .628)
      REAL4 0.0   


.CODE
_main PROC                         ; main procedure

; 2D VECTOR STUFF FIRST
align 16                           ; align because im not lazy i guess
movaps xmm0, vec2D                 ; mov into xmm0 for opperations
movaps xmm1, vec2D                 ; mov into xmm1 for opperations

mulps xmm0, xmm0                   ; multiplies pack single by itself (squares)
haddps xmm0, xmm0                  ; horizontal add (gets sum)
haddps xmm0, xmm0                  ; horizontal add (puts it into every slot. Not sure exactly why, but it does :/ )
sqrtps xmm0, xmm0                  ; square root packed single
divps xmm1, xmm0                   ; division packed single

movups scl2D, xmm1                 ; mov for easier viewing


; 3D STUFF
align 16                           ; align because im not lazy i guess
movaps xmm0, vec3D                 ; mov into xmm0 for opperations
movaps xmm1, vec3D                 ; mov into xmm1 for opperations

mulps xmm0, xmm0                   ; multiplies pack single by itself (squares)
haddps xmm0, xmm0                  ; horizontal add (gets sum)
haddps xmm0, xmm0                  ; horizontal add (puts it into every slot. not sure exactly why, but it does :/ )
sqrtps xmm0, xmm0                  ; square root packed single
divps xmm1, xmm0                   ; division packed single

movups scl3D, xmm1                 ; mov for eeasier viewing


xor rcx, rcx                       ; sets rcx to 0
call ExitProcess                   ; call exit program
_main ENDP                         ; end of main proc
END                                ; end of program
 