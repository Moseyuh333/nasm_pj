; Centralized data segment for all modules.
; Keep DB/DW/EQU declarations here only.

secret_num      db 0
guess_num       db 0
lives           db 5
game_status     db 0
last_hint       db 0
input_tens      db 0
input_ones      db 0

box_top         db '+------------------------------------------------------------+$'
box_blank       db '|                                                            |$'
title_line      db '|                  GAME DOAN SO - NASM 8086                  |$'
rule_line       db '|        Doan so tu 00 den 99. Ban co dung 5 luot choi.      |$'
esc_line        db '|        Nhan ESC bat ky luc nao de thoat ve DOS an toan.    |$'
sep_line        db '+------------------------------------------------------------+$'

label_lives     db 'Luot con lai: $'
label_input     db 'Nhap so co 2 chu so [00..99]: $'
label_hint      db 'Goi y: $'
label_secret    db 'So bi mat la: $'

hint_equal      db 'CHINH XAC! Ban da tim ra so bi mat.$'
hint_big_far    db 'QUA LON! Hay giam xuong nhieu hon.$'
hint_big_near   db 'GAN DUNG ROI! Hoi lon mot chut.$'
hint_small_far  db 'QUA NHO! Hay tang len nhieu hon.$'
hint_small_near db 'GAN DUNG ROI! Hoi nho mot chut.$'
hint_input_err  db 'Chi nhap chu so 0..9. Loi nhap khong bi tru luot.$'
hint_enter_err  db 'Can nhap du 2 chu so truoc khi Enter.$'

win_line        db 'BAN THANG! Nhan phim bat ky de ket thuc.$'
lose_line       db 'HET LUOT! Nhan phim bat ky de ket thuc.$'

spaces_50       db '                                                  $'
spaces_20       db '                    $'
crlf            db 13, 10, '$'
