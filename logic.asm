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

seed_secret_bulls_cows:
    push ax
    push bx
    push cx
    push dx
%ifdef TEST_SECRET
    mov byte [secret_num], TEST_SECRET
%else
.generate:
    mov ah, 00h
    int 1Ah
    mov ax, dx
    xor dx, dx
    mov bx, 100
    div bx      ; dl = remainder (0..99)
    
    ; Check if digits are distinct
    mov al, dl
    mov ah, 0
    mov bl, 10
    div bl      ; al = tens, ah = ones
    cmp al, ah
    je .generate
    
    mov [secret_num], dl
%endif
    pop dx
    pop cx
    pop bx
    pop ax
    ret

compare_bulls_cows:
    push ax
    push bx
    push cx
    push dx

    ; Get digits of guess_num
    mov al, [guess_num]
    mov ah, 0
    mov bl, 10
    div bl      ; al = guess_tens, ah = guess_ones
    mov cl, al  ; cl = guess_tens
    mov ch, ah  ; ch = guess_ones

    ; Get digits of secret_num
    mov al, [secret_num]
    mov ah, 0
    mov bl, 10
    div bl      ; al = secret_tens, ah = secret_ones
    mov dl, al  ; dl = secret_tens
    mov dh, ah  ; dh = secret_ones

    ; Initialize bulls and cows
    mov byte [bulls], 0
    mov byte [cows], 0

    ; Check tens digit of guess (cl)
    cmp cl, dl
    je .tens_bull
    cmp cl, dh
    je .tens_cow
    jmp .check_ones

.tens_bull:
    inc byte [bulls]
    jmp .check_ones

.tens_cow:
    inc byte [cows]

.check_ones:
    ; Check ones digit of guess (ch)
    cmp ch, dh
    je .ones_bull
    cmp ch, dl
    je .ones_cow
    jmp .done_compare

.ones_bull:
    inc byte [bulls]
    jmp .done_compare

.ones_cow:
    inc byte [cows]

.done_compare:
    cmp byte [bulls], 2
    je .win
    mov byte [game_status], 0
    jmp .hint

.win:
    mov byte [game_status], 1

.hint:
    call show_hint
    pop dx
    pop cx
    pop bx
    pop ax
    ret
