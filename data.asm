; Centralized data segment for all modules.
; Keep DB/DW/EQU declarations here only.

secret_num      db 0
guess_num       db 0
lives           db 5
game_status     db 0
last_hint       db 0
input_tens      db 0
input_ones      db 0
game_mode       db 0       ; 0: Menu, 1: Classic, 2: Bulls & Cows
bulls           db 0       ; Bulls counter
cows            db 0       ; Cows counter

box_top         db '+------------------------------------------------------------+$'
box_blank       db '|                                                            |$'
title_line      db '|                  GAME DOAN SO - NASM 8086                  |$'
menu_title      db '|                  MENU CHINH - MOI CHON                     |$'
menu_opt1       db '|            1. Choi game Doan So truyen thong               |$'
menu_opt2       db '|            2. Choi game doan so kieu Bo & Be               |$'
menu_opt3       db '|            3. Huong dan choi (Instructions)                |$'
menu_opt4       db '|            4. Thoat ve DOS                                 |$'
rule_line       db '|       Doan so tu 00 den 99. Ban co dung 10 luot choi.      |$'
rule_line_bc    db '|       Doan so co 2 chu so khac nhau. Ban co 10 luot.       |$'
esc_line        db '|        Nhan ESC bat ky luc nao de thoat ve DOS an toan.    |$'
sep_line        db '+------------------------------------------------------------+$'

inst_title      db '|                  HUONG DAN CHOI / GUIDE                  |$'
inst_line1      db '|  1. Classic: Doan so 00..99. Co 10 luot choi.              |$'
inst_line2      db '|     Bao: QUA LON, QUA NHO hoac GAN DUNG (lech <= 10).      |$'
inst_line3      db '|  2. Bo & Be: Doan so 2 chu so khac nhau. Co 10 luot.       |$'
inst_line4      db '|     Bao: X Bull (dung vi tri), Y Cow (sai vi tri).         |$'
inst_line5      db '|  Nhan phim bat ky de quay lai Menu...                      |$'

label_lives     db 'Luot con lai: $'
label_input     db 'Nhap so co 2 chu so [00..99]: $'
label_hint      db 'Goi y: $'
label_secret    db 'So bi mat la: $'
label_menu_pr   db 'Lua chon cua ban [1..4]: $'
label_play_agn  db 'Ban co muon choi lai? (Y/N): $'

hint_equal      db 'CHINH XAC! Ban da tim ra so bi mat.$'
hint_big_far    db 'QUA LON! Hay giam xuong nhieu hon.$'
hint_big_near   db 'GAN DUNG ROI! Hoi lon mot chut.$'
hint_small_far  db 'QUA NHO! Hay tang len nhieu hon.$'
hint_small_near db 'GAN DUNG ROI! Hoi nho mot chut.$'
hint_input_err  db 'Chi nhap chu so 0..9. Loi nhap khong bi tru luot.$'
hint_enter_err  db 'Can nhap du 2 chu so truoc khi Enter.$'
hint_bulls_lbl  db ' Bull, $'
hint_cows_lbl   db ' Cow$'

win_line        db 'BAN THANG! $'
lose_line       db 'HET LUOT! $'

spaces_50       db '                                                  $'
spaces_20       db '                    $'
crlf            db 13, 10, '$'

