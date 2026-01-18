; Akiva Nugent                          ; comment of my name ("Akiva Nugent")
; CSI-370 Assignment 6                  ; comment of the class/assignment ("CSI-370 Assignment 6")
                                        ; blank line :)
extrn promptUser : PROC                 ;  cpp function
extrn getInt : PROC                     ;  cpp function
extrn displaySum : PROC                 ;  cpp function


.CODE                                   ; code section
asmMain PROC                            ; main procedure 
    call promptUser                     ; call cpp function

    call getInt                         ; call cpp funtion -- prompt user
    mov rbx, rax                        ; mov int from user to rbx

    call getInt                         ; call cpp function -- user input
     
    add rax, rbx                        ; add rbx and rax
    
    mov rcx, rax                        ; mov sum to rcx for print
    
    call displaySum                     ; call cpp function -- print

    ret
asmMain ENDP
END                                     ; end of program