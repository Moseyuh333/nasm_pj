; Game Doan So - NASM 16-bit .COM entry point
; Build: nasm -f bin main.asm -o build\guess.com

bits 16
org 100h

    jmp start

%include "data.asm"
%include "ui.asm"
%include "io.asm"
%include "logic.asm"

start:
    push cs
    pop ds
    push cs
    pop es

    call clear_screen
    call draw_layout
    call seed_secret

    mov cx, 5
    mov [lives], cl
    mov byte [game_status], 0

game_loop:
    mov [lives], cl
    call update_lives_panel
    call show_prompt
    call read_guess
    jc exit_game

    mov [guess_num], al
    call compare_guess

    cmp byte [game_status], 1
    je win_game

    dec cx
    mov [lives], cl
    cmp cx, 0
    je lose_game

    jmp game_loop

win_game:
    call show_win
    jmp wait_and_exit

lose_game:
    call show_lose
    jmp wait_and_exit

wait_and_exit:
    call wait_key

exit_game:
    mov ax, 4C00h
    int 21h
