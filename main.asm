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

menu_loop:
    call draw_menu
    call read_menu_choice
    jc exit_game
    cmp al, '4'
    je exit_game
    cmp al, '3'
    je show_instructions
    cmp al, '2'
    je set_mode_bc
    
    ; Mode 1 (Classic)
    mov byte [game_mode], 1
    jmp start_game

set_mode_bc:
    mov byte [game_mode], 2
    jmp start_game

show_instructions:
    call draw_instructions
    jmp menu_loop

start_game:
    call clear_screen
    call draw_layout
    
    cmp byte [game_mode], 2
    je .init_bc
    call seed_secret
    jmp .init_common
.init_bc:
    call seed_secret_bulls_cows
.init_common:
    mov cx, 10
    mov [lives], cl
    mov byte [game_status], 0

game_loop:
    mov [lives], cl
    call update_lives_panel
    call show_prompt
    call read_guess
    jc menu_loop        ; ESC returns to Main Menu

    mov [guess_num], al
    cmp byte [game_mode], 2
    je .compare_bc
    call compare_guess
    jmp .after_compare
.compare_bc:
    call compare_bulls_cows
.after_compare:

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
    call ask_play_again
    jc menu_loop        ; If No/ESC, return to menu
    jmp start_game      ; If Yes, restart current game mode

exit_game:
    call clear_screen
    mov ax, 4C00h
    int 21h
