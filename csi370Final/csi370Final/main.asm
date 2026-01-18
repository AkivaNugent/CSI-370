extrn ExitProcess   : proc
extrn GetStdHandle  : proc
extrn WriteConsoleA : proc 
extrn ReadConsoleA  : proc

.data

playerBoard1 QWORD 0
playerBoard2 QWORD 0
placedBoard  QWORD 0
toPlace QWORD ?

verticalMask  QWORD 071C71C71C7h
fDiagonalMask QWORD 01C71C7h
bDiagonalMask QWORD 0E38E38h
topRowMask    QWORD 1F7DF7DF7DFh
bottomRowMask QWORD 3EFBEFBEFBEh

coutHandle    QWORD ?
bytesWritten  QWORD ?

boardHead     BYTE "  1   2   3   4   5   6   7  ", 13, 10, 0
rowDivider    BYTE "+---+---+---+---+---+---+---+", 13, 10, 0
cellEmpty     BYTE "|   ", 0
cellPlayer1   BYTE "| X ", 0
cellPlayer2   BYTE "| O ", 0
cellEnder     BYTE "|", 13, 10, 0
newLine       BYTE 13, 10, 0

cinhandle     QWORD ?
charsRead     QWORD ?
userPrompt    BYTE "Enter Colunm (1-7): ", 0
invalidPrompt BYTE "Column Full. Try Again.", 13, 10, 0
buffer        BYTE 10 DUP(0)

winnerMessage BYTE "YOU WON!", 0
loserMessage  BYTE "loser.", 0
drawMessage   BYTE "You didnt lose. Could be worse.", 0

negInf        QWORD 8000000000000000h
posInf        QWORD 7FFFFFFFFFFFFFFFh
debugCount    QWORD 0

numWinLines   QWORD 69 
winLines      QWORD 00000000000041041h   ; jipity wrote these winLines for me
              QWORD 00000000001041040h   ;  so i wouldnt have to :)
              QWORD 00000000041041000h
              QWORD 00000001041040000h
              QWORD 00000000000082082h
              QWORD 00000000002082080h
              QWORD 00000000082082000h
              QWORD 00000002082080000h
              QWORD 00000000000104104h
              QWORD 00000000004104100h
              QWORD 00000000104104000h
              QWORD 00000004104100000h
              QWORD 00000000000208208h
              QWORD 00000000008208200h
              QWORD 00000000208208000h
              QWORD 00000008208200000h
              QWORD 00000000000410410h
              QWORD 00000000010410400h
              QWORD 00000000410410000h
              QWORD 00000010410400000h
              QWORD 00000000000820820h
              QWORD 00000000020820800h
              QWORD 00000000820820000h
              QWORD 00000020820800000h
              QWORD 0000000000000000Fh
              QWORD 0000000000000001Eh
              QWORD 0000000000000003Ch
              QWORD 000000000000003C0h
              QWORD 00000000000000780h
              QWORD 00000000000000F00h
              QWORD 0000000000000F000h
              QWORD 0000000000001E000h
              QWORD 0000000000003C000h
              QWORD 000000000003C0000h
              QWORD 00000000000780000h
              QWORD 00000000000F00000h
              QWORD 0000000000F000000h
              QWORD 0000000001E000000h
              QWORD 0000000003C000000h
              QWORD 000000003C0000000h
              QWORD 00000000780000000h
              QWORD 00000000F00000000h
              QWORD 0000000F000000000h
              QWORD 0000001E000000000h
              QWORD 0000003C000000000h
              QWORD 00000000000204081h
              QWORD 00000000000408102h
              QWORD 00000000000810204h
              QWORD 00000000008102040h
              QWORD 00000000010204080h
              QWORD 00000000020408100h
              QWORD 00000000204081000h
              QWORD 00000000408102000h
              QWORD 00000000810204000h
              QWORD 00000008102040000h
              QWORD 00000010204080000h
              QWORD 00000020408100000h
              QWORD 00000000000042108h
              QWORD 00000000000084210h
              QWORD 00000000000108420h
              QWORD 00000000001084200h
              QWORD 00000000002108400h
              QWORD 00000000004210800h
              QWORD 00000000042108000h
              QWORD 00000000084210000h
              QWORD 00000000108420000h
              QWORD 00000001084200000h
              QWORD 00000002108400000h
              QWORD 00000004210800000h

.code
_main PROC
    sub rsp, 28h
    
    call OutputHandle
    call InputHandle

    mov rcx, playerBoard1
    mov rdx, playerBoard2
    call PrintBoard

GameLoop:

;user
    call getInput

    lea rcx, playerBoard1
    mov rdx, rax
    call PlacePiece
    
    mov rcx, playerBoard1
    mov rdx, playerBoard2
    call PrintBoard

    mov rcx, playerBoard1
    call CheckWin
    test rax, rax
    jnz Win


;com
    mov rcx, playerBoard2
    mov rdx, playerBoard1
    mov r8, placedBoard
    mov r9, 3
    call FindBestMove

    lea rcx, playerBoard2
    mov rdx, rax
    call PlacePiece

    mov rcx, playerBoard1
    mov rdx, playerBoard2
    call PrintBoard

    mov rcx, playerBoard2
    call CheckWin
    test rax, rax
    jnz Lose

    mov rcx, placedBoard
    call CheckDraw
    test rax, rax
    jnz Draw

jmp GameLoop

Win:
    lea rcx, winnerMessage
    call PrintToConsole
    jmp EndGame

Lose:
    lea rcx, loserMessage
    call PrintToConsole
    jmp EndGame

Draw:
    lea rcx, drawMessage
    call PrintToConsole
    jmp EndGame

EndGame:
    add rsp, 28h
    xor rcx, rcx
    call ExitProcess
_main ENDP



;PROCEDURES >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;--------------------------------------------------------------------------------
; Place piece procedure
; Places a piece in the next availible spot for the given player
;
; Arguments:
;	rcx = pointer to player board
;	rdx = column number
;
; Registers Messed With:
;	a, c, d, 8
;--------------------------------------------------------------------------------
PlacePiece PROC
	mov rax, 127
	mov r8, rcx
	mov rcx, rdx
	imul ecx, 6
	shl rax, cl

	mov rdx, placedBoard
	not rdx
	and rax, rdx

	mov rdx, rax
	neg rdx
	and rax, rdx
	mov toPlace, rax

	mov rcx, [r8]
	or rcx, rax
	mov [r8], rcx
	or [placedBoard], rax
	ret
PlacePiece ENDP

;--------------------------------------------------------------------------------
; Check Win procedure
; Checks the board for a winning state
;
; Arguments:
;	rcx = player board value
;
; Registers Messed With:
;	a, c, d, 8, 9
;
; Returns:
;	rax = 1 if game won, 0 if not
;--------------------------------------------------------------------------------
CheckWin PROC
	mov rax, rcx

;horizontal
	mov r9, rax
	shr r9, 6
	and r9, rax
	mov rdx, r9
	shr rdx, 12
	and rdx, r9
	test rdx, rdx
	jnz Winner
	
;Verticle
	mov r9, rax
	shr r9, 1
	and r9, rax
	mov rdx, r9
	shr rdx, 2
	and rdx, r9
	mov r8, verticalMask
	and rdx, r8
	test rdx, rdx
	jnz Winner

;diagonal /
	mov r9, rax
	shr r9, 7
	and r9, rax
	mov rdx, r9
	shr rdx, 14
	and rdx, r9
	mov r8, fDiagonalMask
	and rdx, r8
	test rdx, rdx
	jnz Winner

;diagonal \
	mov r9, rax
	shr r9, 5
	and r9, rax
	mov rdx, r9
	shr rdx, 10
	and rdx, r9
	mov r8, bDiagonalMask
	and rdx, r8
	test rdx, rdx
	jnz Winner

;No win
	xor rax, rax
	ret

Winner:
	mov rax, 1
	ret

CheckWin ENDP

;--------------------------------------------------------------------------------
; Check Draw procedure
; Checks the placed board to see if its full (the only draw condition)
;
; Arguments:
;	rcx = placed board value
;
; Registers Messed With:
;	a
;
; Returns:
;	rax = 1 if draw, 0 if not
;--------------------------------------------------------------------------------
CheckDraw PROC
	mov rax, rcx
	mov rdx, 03FFFFFFFFFFh
	cmp rax, rdx
	jge Draw

	xor rax, rax
	ret

Draw:
	mov rax, 1
	ret

CheckDraw ENDP


;--------------------------------------------------------------------------------
; Validate Position procedure
; Validates the column for a move (checks if full)
;
; Arguments:
;	rcx = column selection (0-6)
;
; Registers Messed With:
;	a, c, d
;
; Returns:
;	rax = 1 if valid position, 0 if not
;--------------------------------------------------------------------------------
ValidPos PROC
	cmp rcx, 6
	ja Invalid

	mov rax, 32
	imul ecx, 6
	shl rax, cl

	mov rdx, placedBoard
	test rax, rdx
	jnz Invalid

	mov rax, 1
	ret

Invalid:
	xor rax, rax
	ret

ValidPos ENDP


;--------------------------------------------------------------------------------
; Get possible valid moves procedure
; COM - Return valid columns to be played
;
; Returns:
;	rax = 7-bits sequence where 1 = valid, 0 = invalid
;
; Registers Messed With:
;	a, c, d, 8
;--------------------------------------------------------------------------------
PosibleMovs PROC
	xor r9, r9
	xor r8, r8

CheckColumn:
	cmp r9, 7
	jge Done

	mov rcx, r9
	call ValidPos

	mov rcx, r9
	shl rax, cl
	or r8, rax

	inc r9
	jmp CheckColumn

Done:
	mov rax, r8
	ret

PosibleMovs ENDP

;--------------------------------------------------------------------------------
; Evaluate Board
; Count the number of possible winning lines still available to a player
; A winning line is one that contains no opponent pieces
;
; Arguments:
;   rcx = player board
;   rdx = opponent board
;
; Registers Messed With:
;   a, c, d, 8, 9, 10, 11
;
; Returns:
;   rax = count of available winning lines
;--------------------------------------------------------------------------------
EvalBoard PROC
    mov r10, rcx
    mov r11, rdx
    
    xor r8, r8
    xor r9, r9
    
    lea rax, winLines
    
EvalLoop:
    cmp r9, 69
    jge EvalDone
    
    mov rcx, [rax + r9*8]
    
    test rcx, r11
    jnz EvalNext
    
    inc r8
    
EvalNext:
    inc r9
    jmp EvalLoop
    
EvalDone:
    mov rax, r8
    ret

EvalBoard ENDP

;--------------------------------------------------------------------------------
; MinimaxAB
;   recursive minimax algorithm
;
; Arguments:
;   rcx = com board
;   rdx = player board
;   r8  = placed board
;   r9  = depth remaining
;   [rbp+38h] = isMaximizing (1 = com turn, 0 = player turn)
;
; Returns:
;   rax = best player evaluation score
;--------------------------------------------------------------------------------
MinimaxAB PROC
    sub rsp, 68h
    
    mov [rsp+40h], rbx
    mov [rsp+48h], r12
    mov [rsp+50h], r13
    mov [rsp+58h], r14
    mov [rsp+60h], r15
    
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov r15, r9
    mov rbx, [rsp+88h]
    
    inc [debugCount]
    
    mov rcx, r12
    call CheckWin
    test rax, rax
    jnz WinCase
    
    mov rcx, r13
    call CheckWin
    test rax, rax
    jnz LoseCase

    mov rcx, r14
    call CheckDraw
    test rax, rax
    jnz DrawCase
    
    test r15, r15
    jz BaseCase
    
    test rbx, rbx
    jz MinTurn

Maximize:
    mov rax, negInf
    mov [rsp+30h], rax
    mov qword ptr [rsp+38h], 0
    
MaxLoop:
    cmp qword ptr [rsp+38h], 7
    jge MaxDone
    
    mov rcx, [rsp+38h]
    mov rdx, r14
    call IsValidColumn
    test rax, rax
    jz MaxNext
    
    mov rcx, [rsp+38h]
    mov rdx, r14
    call SimPlacePiece
    mov [rsp+28h], rax

    mov rcx, r12
    or rcx, [rsp+28h]
    mov rdx, r13
    mov r8, r14
    or r8, [rsp+28h]
    mov r9, r15
    dec r9
    mov qword ptr [rsp+20h], 0
    
    call MinimaxAB
    
    cmp rax, [rsp+30h]
    jle MaxNext
    mov [rsp+30h], rax
    
MaxNext:
    inc qword ptr [rsp+38h]
    jmp MaxLoop
    
MaxDone:
    mov rax, [rsp+30h]
    jmp MMDone

MinTurn:
    mov rax, posInf
    mov [rsp+30h], rax
    mov qword ptr [rsp+38h], 0
    
MinLoop:
    cmp qword ptr [rsp+38h], 7
    jge MinDone
    
    mov rcx, [rsp+38h]
    mov rdx, r14
    call IsValidColumn
    test rax, rax
    jz MinNext
    
    mov rcx, [rsp+38h]
    mov rdx, r14
    call SimPlacePiece
    mov [rsp+28h], rax
    
    mov rcx, r12
    mov rdx, r13
    or rdx, [rsp+28h]
    mov r8, r14
    or r8, [rsp+28h]
    mov r9, r15
    dec r9
    mov qword ptr [rsp+20h], 1
    
    call MinimaxAB
    
    cmp rax, [rsp+30h]
    jge MinNext
    mov [rsp+30h], rax
    
MinNext:
    inc qword ptr [rsp+38h]
    jmp MinLoop
    
MinDone:
    mov rax, [rsp+30h]
    jmp MMDone

BaseCase:
    mov rcx, r12
    mov rdx, r13
    call EvalBoard
    mov [rsp+28h], rax
    
    mov rcx, r13
    mov rdx, r12
    call EvalBoard
    mov r10, [rsp+28h]
    sub r10, rax
    
    mov rax, r10
    jmp MMDone

WinCase:
    mov rax, 10000000
    jmp MMDone
    
LoseCase:
    mov rax, -10000000
    jmp MMDone
    
DrawCase:
    xor rax, rax
    jmp MMDone
    
MMDone:
    mov rbx, [rsp+40h]
    mov r12, [rsp+48h]
    mov r13, [rsp+50h]
    mov r14, [rsp+58h]
    mov r15, [rsp+60h]
    add rsp, 68h
    ret

MinimaxAB ENDP

;--------------------------------------------------------------------------------
; FindBestMove
;   Find optimal column for COM
;
; Arguments:
;   rcx = COM player board
;   rdx = player player board
;   r8  = placed board 
;   r9  = search depth
;
; Returns:
;   rax = best column (0-6)
;--------------------------------------------------------------------------------
FindBestMove PROC
    sub rsp, 68h
    
    mov [rsp+40h], rbx
    mov [rsp+48h], r12
    mov [rsp+50h], r13
    mov [rsp+58h], r14
    mov [rsp+60h], r15
    
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov r15, r9
    
    xor rbx, rbx
    
UrgentWin:
    cmp rbx, 7
    jge NoUrgentWin
    
    mov rcx, rbx
    mov rdx, r14
    call IsValidColumn
    test rax, rax
    jz UrgentWinNext
    
    mov rcx, rbx
    mov rdx, r14
    call SimPlacePiece
    
    mov rcx, r12
    or rcx, rax
    call CheckWin
    test rax, rax
    jnz FoundUrgentWin
    
UrgentWinNext:
    inc rbx
    jmp UrgentWin
    
FoundUrgentWin:
    mov rax, rbx
    jmp FindCleanup
    
NoUrgentWin:
    xor rbx, rbx
    
UrgentBlock:
    cmp rbx, 7
    jge NoUrgentBlock
    
    mov rcx, rbx
    mov rdx, r14
    call IsValidColumn
    test rax, rax
    jz UrgentBlockNext
    
    mov rcx, rbx
    mov rdx, r14
    call SimPlacePiece
    
    mov rcx, r13
    or rcx, rax
    call CheckWin
    test rax, rax
    jnz FoundUrgentBlock
    
UrgentBlockNext:
    inc rbx
    jmp UrgentBlock
    
FoundUrgentBlock:
    mov rax, rbx
    jmp FindCleanup
    
NoUrgentBlock:
    mov qword ptr [rsp+30h], -1
    mov rax, negInf
    mov [rsp+38h], rax
    xor rbx, rbx
    
Find:
    cmp rbx, 7
    jge FindDone
    
    mov rcx, rbx
    mov rdx, r14
    call IsValidColumn
    test rax, rax
    jz FindNext
    
    mov rcx, rbx
    mov rdx, r14
    call SimPlacePiece
    mov [rsp+28h], rax
    
    mov rcx, r12
    or rcx, [rsp+28h]
    mov rdx, r13
    mov r8, r14
    or r8, [rsp+28h]
    mov r9, r15
    dec r9
    mov qword ptr [rsp+20h], 1
    
    call MinimaxAB
    
    cmp rax, [rsp+38h]
    jle FindNext
    
    mov [rsp+38h], rax
    mov [rsp+30h], rbx
    
FindNext:
    inc rbx
    jmp Find
    
FindDone:
    mov rax, [rsp+30h]
    
FindCleanup:
    mov rbx, [rsp+40h]
    mov r12, [rsp+48h]
    mov r13, [rsp+50h]
    mov r14, [rsp+58h]
    mov r15, [rsp+60h]
    add rsp, 68h
    ret
    
FindBestMove ENDP

;--------------------------------------------------------------------------------
; IsValidColumn
;   Check if a column can accept a piece
;
; Arguments:
;   rcx = column number
;   rdx = placed board
;
; Returns:
;   rax = 1 if valid, 0 if invalid
;--------------------------------------------------------------------------------
IsValidColumn PROC
    cmp rcx, 6
    ja InvalidCol
    
    mov rax, 32
    push rcx
    imul ecx, 6
    shl rax, cl
    pop rcx
    
    test rax, rdx
    jnz InvalidCol
    
    mov rax, 1
    ret
    
InvalidCol:
    xor rax, rax
    ret

IsValidColumn ENDP

;--------------------------------------------------------------------------------
; SimPlacePiece
;  Same as PlacePiece, but does not effect actualboards
;
; Arguments:
;   rcx = column numbes
;   rdx = placed board
;
; Returns:
;   rax = placed position
;
;--------------------------------------------------------------------------------
SimPlacePiece PROC
    mov rax, 127
    push rcx
    imul ecx, 6
    shl rax, cl
    pop rcx
    
    mov r8, rdx
    not r8
    and rax, r8
    
    mov r8, rax
    neg r8
    and rax, r8
    ret

SimPlacePiece ENDP

;--------------------------------------------------------------------------------
; Get Output Handle/ Prep for console outputs
;
; Arguments:
;
; Registers Messed With:
;   a, c
;--------------------------------------------------------------------------------
OutputHandle PROC
    mov rcx, -11
    call GetStdHandle
    mov coutHandle, rax
    ret

OutputHandle ENDP
;--------------------------------------------------------------------------------
; Get Input Handle/ Prep for console iputs
;
; Arguments:
;
; Registers Messed With:
;   a, c
;--------------------------------------------------------------------------------
InputHandle PROC
    mov rcx, -10
    call GetStdHandle
    mov cinHandle, rax
    ret

InputHandle ENDP

;--------------------------------------------------------------------------------
; PrintToConsole Procedure
; Print string to console
;
; Arguments:
;   rcx = pointer to string being printed
;
; Registers Messed With:
;   a, c, d, 8, 9
;--------------------------------------------------------------------------------
PrintToConsole PROC
    mov r10, rcx
    xor rax, rax

StringLength:
    cmp byte ptr [r10], 0
    je ContDone

    inc rax
    inc r10
    jmp StringLength

ContDone:
    mov rdx, rcx
    mov rcx, coutHandle
    mov r8, rax
    lea r9, bytesWritten
    push 0

    sub rsp, 20h
    call WriteConsoleA
    add rsp, 28h

    ret

PrintToConsole ENDP

;--------------------------------------------------------------------------------
; PrintBoard Procedure
; Print the board to the console
;
; Arguments:
;   rcx = player1 board
;   rdx = player2 board
;
; Registers Messed With:
;   a, b, c, d, 8-15
;--------------------------------------------------------------------------------
PrintBoard PROC
    push rbp
    mov rbp, rsp
    sub rsp, 30h

    push r12
    push r13
    push r14
    push r15

    mov r12, rcx
    mov r13, rdx
    
    lea rcx, boardHead
    call PrintToConsole

    lea rcx, rowDivider
    call PrintToConsole

    mov r14, 5

Row:
    cmp r14, 0
    jl Done

    xor r15, r15

Col:
    cmp r15, 7
    jge RowDone

    mov rcx, r15
    imul rcx, 6
    add rcx, r14

    mov rax, 1
    shl rax, cl
    test r12, rax
    jnz PrintPlayer1

    mov rax, 1
    shl rax, cl
    test r13, rax
    jnz PrintPlayer2

    lea rcx, cellEmpty
    call PrintToConsole
    jmp NextCol
    
PrintPlayer1:
    lea rcx, cellPlayer1
    call PrintToConsole
    jmp NextCol

PrintPlayer2:
    lea rcx, cellPlayer2
    call PrintToConsole
    jmp NextCol

NextCol:
    inc r15
    jmp Col

RowDone:
    lea rcx, cellEnder
    call PrintToConsole
    lea rcx, rowDivider
    call PrintToConsole

    dec r14
    jmp Row


Done:
    lea rcx, newLine
    call PrintToConsole

    pop r15
    pop r14
    pop r13
    pop r12

    add rsp, 30h
    pop rbp
    ret

PrintBoard ENDP

;--------------------------------------------------------------------------------
; GetInput Procedure
; Get players input for columun number
;
; Arguments:
;
; Registers Messed With:
;--------------------------------------------------------------------------------
GetInput PROC
    sub rsp, 28h

Prompt:
    lea rcx, userPrompt
    call PrintToConsole

    mov rcx, cinHandle
    lea rdx, buffer
    mov r8, 10
    lea r9, charsRead
    mov qword ptr [rsp+20h], 0
    call ReadConsoleA

    movzx rax, byte ptr [buffer]
    sub rax, 49

    cmp rax, 7
    jge Prompt

    mov rcx, rax
    mov r8, rax
    call ValidPos
    test rax, rax
    jz ColFull

    mov rax, r8
    add rsp, 28h
    ret

ColFull:
    lea rcx, invalidPrompt
    call PrintToConsole
    jmp Prompt

GetInput ENDP

END