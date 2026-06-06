; Input procedures. No data declarations in this file.

read_guess:
    push bx
    push dx

.first_digit:
    call read_key
    jc .escape
    cmp al, 13
    je .enter_too_soon
    call is_digit
    jnc .bad_first
    mov [input_tens], al

.second_digit:
    call read_key
    jc .escape
    cmp al, 13
    je .enter_too_soon
    call is_digit
    jnc .bad_second
    mov [input_ones], al

.confirm:
    call read_key
    jc .escape
    cmp al, 13
    je .convert
    call show_input_error
    call show_prompt
    jmp .first_digit

.convert:
    mov al, [input_tens]
    sub al, '0'
    mov bl, 10
    mul bl
    mov bl, [input_ones]
    sub bl, '0'
    add al, bl
    clc
    jmp .done

.bad_first:
    call erase_last_char
    call show_input_error
    call show_prompt
    jmp .first_digit

.bad_second:
    call erase_last_char
    call show_input_error
    call show_prompt
    jmp .first_digit

.enter_too_soon:
    call show_enter_error
    call show_prompt
    jmp .first_digit

.escape:
    stc

.done:
    pop dx
    pop bx
    ret

read_key:
    mov ah, 01h
    int 21h
    cmp al, 1Bh
    je .esc
    clc
    ret
.esc:
    stc
    ret

is_digit:
    cmp al, '0'
    jb .no
    cmp al, '9'
    ja .no
    stc
    ret
.no:
    clc
    ret

erase_last_char:
    push ax
    push dx
    mov dl, 08h
    mov ah, 02h
    int 21h
    mov dl, ' '
    mov ah, 02h
    int 21h
    mov dl, 08h
    mov ah, 02h
    int 21h
    pop dx
    pop ax
    ret
