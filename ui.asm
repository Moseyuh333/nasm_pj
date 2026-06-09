; UI procedures. No data declarations in this file.

clear_screen:
    push ax
    push bx
    push cx
    push dx
    mov ax, 0600h
    mov bh, 1Fh
    mov cx, 0000h
    mov dx, 184Fh
    int 10h
    mov dh, 0
    mov dl, 0
    call set_cursor
    pop dx
    pop cx
    pop bx
    pop ax
    ret

set_cursor:
    push ax
    push bx
    mov ah, 02h
    mov bh, 00h
    int 10h
    pop bx
    pop ax
    ret

print_str:
    push ax
    mov ah, 09h
    int 21h
    pop ax
    ret

print_char:
    push ax
    push dx
    mov dl, al
    mov ah, 02h
    int 21h
    pop dx
    pop ax
    ret

draw_layout:
    push ax
    push dx

    mov dh, 1
    mov dl, 8
    call set_cursor
    mov dx, box_top
    call print_str

    mov dh, 2
    mov dl, 8
    call set_cursor
    mov dx, title_line
    call print_str

    mov dh, 3
    mov dl, 8
    call set_cursor
    cmp byte [game_mode], 2
    je .bc_rule
    mov dx, rule_line
    jmp .print_rule
.bc_rule:
    mov dx, rule_line_bc
.print_rule:
    call print_str

    mov dh, 4
    mov dl, 8
    call set_cursor
    mov dx, esc_line
    call print_str

    mov dh, 5
    mov dl, 8
    call set_cursor
    mov dx, sep_line
    call print_str

    mov dh, 7
    mov dl, 12
    call set_cursor
    mov dx, label_lives
    call print_str

    mov dh, 9
    mov dl, 12
    call set_cursor
    mov dx, label_input
    call print_str

    mov dh, 11
    mov dl, 12
    call set_cursor
    mov dx, label_hint
    call print_str

    mov dh, 14
    mov dl, 8
    call set_cursor
    mov dx, sep_line
    call print_str

    pop dx
    pop ax
    ret

draw_menu:
    push ax
    push dx
    call clear_screen

    mov dh, 1
    mov dl, 8
    call set_cursor
    mov dx, box_top
    call print_str

    mov dh, 2
    mov dl, 8
    call set_cursor
    mov dx, title_line
    call print_str

    mov dh, 3
    mov dl, 8
    call set_cursor
    mov dx, sep_line
    call print_str

    mov dh, 4
    mov dl, 8
    call set_cursor
    mov dx, box_blank
    call print_str

    mov dh, 5
    mov dl, 8
    call set_cursor
    mov dx, menu_title
    call print_str

    mov dh, 6
    mov dl, 8
    call set_cursor
    mov dx, sep_line
    call print_str

    mov dh, 7
    mov dl, 8
    call set_cursor
    mov dx, menu_opt1
    call print_str

    mov dh, 8
    mov dl, 8
    call set_cursor
    mov dx, menu_opt2
    call print_str

    mov dh, 9
    mov dl, 8
    call set_cursor
    mov dx, menu_opt3
    call print_str

    mov dh, 10
    mov dl, 8
    call set_cursor
    mov dx, menu_opt4
    call print_str

    mov dh, 11
    mov dl, 8
    call set_cursor
    mov dx, sep_line
    call print_str

    mov dh, 13
    mov dl, 12
    call set_cursor
    mov dx, label_menu_pr
    call print_str

    pop dx
    pop ax
    ret

draw_instructions:
    push ax
    push dx
    call clear_screen

    mov dh, 1
    mov dl, 8
    call set_cursor
    mov dx, box_top
    call print_str

    mov dh, 2
    mov dl, 8
    call set_cursor
    mov dx, title_line
    call print_str

    mov dh, 3
    mov dl, 8
    call set_cursor
    mov dx, sep_line
    call print_str

    mov dh, 4
    mov dl, 8
    call set_cursor
    mov dx, inst_title
    call print_str

    mov dh, 5
    mov dl, 8
    call set_cursor
    mov dx, sep_line
    call print_str

    mov dh, 6
    mov dl, 8
    call set_cursor
    mov dx, inst_line1
    call print_str

    mov dh, 7
    mov dl, 8
    call set_cursor
    mov dx, inst_line2
    call print_str

    mov dh, 8
    mov dl, 8
    call set_cursor
    mov dx, inst_line3
    call print_str

    mov dh, 9
    mov dl, 8
    call set_cursor
    mov dx, inst_line4
    call print_str

    mov dh, 10
    mov dl, 8
    call set_cursor
    mov dx, inst_line5
    call print_str

    mov dh, 11
    mov dl, 8
    call set_cursor
    mov dx, sep_line
    call print_str

    call wait_key

    pop dx
    pop ax
    ret

update_lives_panel:
    push ax
    push dx
    mov dh, 7
    mov dl, 27
    call set_cursor
    mov al, [lives]
    add al, '0'
    call print_char
    mov al, ' '
    call print_char
    pop dx
    pop ax
    ret

show_prompt:
    push dx
    mov dh, 9
    mov dl, 42
    call set_cursor
    mov dx, spaces_20
    call print_str
    mov dh, 9
    mov dl, 42
    call set_cursor
    pop dx
    ret

clear_hint:
    push dx
    mov dh, 11
    mov dl, 19
    call set_cursor
    mov dx, spaces_50
    call print_str
    mov dh, 11
    mov dl, 19
    call set_cursor
    pop dx
    ret

show_input_error:
    push dx
    call clear_hint
    mov dx, hint_input_err
    call print_str
    pop dx
    ret

show_enter_error:
    push dx
    call clear_hint
    mov dx, hint_enter_err
    call print_str
    pop dx
    ret

show_hint:
    push ax
    push dx
    call clear_hint
    cmp byte [game_mode], 2
    je .bulls_cows

    ; Classic Mode hints
    cmp byte [last_hint], 1
    je .equal
    cmp byte [last_hint], 2
    je .big_far
    cmp byte [last_hint], 3
    je .big_near
    cmp byte [last_hint], 4
    je .small_far
    mov dx, hint_small_near
    jmp .print
.equal:
    mov dx, hint_equal
    jmp .print
.big_far:
    mov dx, hint_big_far
    jmp .print
.big_near:
    mov dx, hint_big_near
    jmp .print
.small_far:
    mov dx, hint_small_far
.print:
    call print_str
    jmp .done

.bulls_cows:
    ; Bulls & Cows hints
    mov al, [bulls]
    add al, '0'
    call print_char
    mov dx, hint_bulls_lbl
    call print_str
    mov al, [cows]
    add al, '0'
    call print_char
    mov dx, hint_cows_lbl
    call print_str

.done:
    pop dx
    pop ax
    ret

show_win:
    push dx
    call clear_hint
    mov dx, win_line
    call print_str
    pop dx
    ret

show_lose:
    push ax
    push dx
    call clear_hint
    mov dx, lose_line
    call print_str
    mov dh, 12
    mov dl, 19
    call set_cursor
    mov dx, label_secret
    call print_str
    mov al, [secret_num]
    call print_two_digits
    pop dx
    pop ax
    ret

print_two_digits:
    push ax
    push bx
    mov ah, 0
    mov bl, 10
    div bl
    add al, '0'
    call print_char
    mov al, ah
    add al, '0'
    call print_char
    pop bx
    pop ax
    ret

wait_key:
    push ax
    mov ah, 08h
    int 21h
    pop ax
    ret
