; Game logic procedures. No data declarations in this file.

seed_secret:
    push ax
    push bx
    push cx
    push dx
%ifdef TEST_SECRET
    mov byte [secret_num], TEST_SECRET
%else
    mov ah, 00h
    int 1Ah
    mov ax, dx
    xor dx, dx
    mov bx, 100
    div bx
    mov [secret_num], dl
%endif
    pop dx
    pop cx
    pop bx
    pop ax
    ret

compare_guess:
    push ax
    push bx
    mov al, [guess_num]
    mov bl, [secret_num]
    cmp al, bl
    je .equal
    ja .guess_bigger

.guess_smaller:
    mov ah, bl
    sub ah, al
    cmp ah, 10
    ja .small_far
    mov byte [last_hint], 5
    jmp .hint
.small_far:
    mov byte [last_hint], 4
    jmp .hint

.guess_bigger:
    mov ah, al
    sub ah, bl
    cmp ah, 10
    ja .big_far
    mov byte [last_hint], 3
    jmp .hint
.big_far:
    mov byte [last_hint], 2
    jmp .hint

.equal:
    mov byte [game_status], 1
    mov byte [last_hint], 1

.hint:
    call show_hint
    pop bx
    pop ax
    ret
