# Chào Bé Lập Trình Viên! 🌟 Chào mừng con đến với Thế Giới Assembly!

Hôm nay, chú sẽ dẫn con đi khám phá một trò chơi rất thú vị tên là **"Game Đoán Số"** (Guessing Game). 

Điều đặc biệt là trò chơi này không viết bằng những ngôn ngữ hiện đại như Python hay Scratch, mà được viết bằng **Assembly 8086 (NASM)**. Đây là "ngôn ngữ của máy tính" — ngôn ngữ mà các chú rô-bốt CPU (bộ não máy tính) có thể hiểu trực tiếp mà không cần dịch nhiều.

Hãy tưởng tượng chúng ta đang trò chuyện trực tiếp với bộ não của máy tính nhé! Chú sẽ giải thích cho con theo cách dễ hiểu nhất, giống như chơi đồ chơi vậy!

---

## 🚀 1. Những khái niệm siêu đơn giản trước khi bắt đầu

Trước khi đọc mã nguồn, chúng ta hãy làm quen với các "nhân vật" trong máy tính:

1. **Chú rô-bốt CPU**: Bộ não của máy tính, chuyên thực hiện các lệnh.
2. **Thanh ghi (Registers - AX, BX, CX, DX...)**: Những chiếc **túi quần** của chú rô-bốt. CPU chỉ có vài chiếc túi để đựng số thôi. 
   - `AX`, `BX`, `CX`, `DX` là các túi to (16-bit).
   - `AL`, `AH`, `BL`, `BH`... là ngăn nhỏ bên trong túi to (8-bit). Ví dụ: túi `AX` được chia đôi thành `AH` (nửa cao - High) và `AL` (nửa thấp - Low).
3. **Bộ nhớ (RAM)**: Giống như các **hộp đồ chơi có dán nhãn**. Chúng ta cất số vào đây khi túi quần của CPU đã đầy. Ví dụ: hộp `secret_num` chứa số bí mật, hộp `lives` chứa số mạng sống.
4. **Tiếng Chuông Gọi Giúp Đỡ (Ngắt - Interrupt - `int 21h` hoặc `int 10h`)**: Máy tính có những chú trợ lý (Hệ điều hành DOS/BIOS). Khi CPU muốn vẽ hình lên màn hình hay nghe ngóng xem bé có bấm phím nào không, CPU sẽ rung chuông bằng lệnh `int`. `int 21h` là chuông gọi chú trợ lý DOS, `int 10h` là chuông gọi chú trợ lý Màn Hình.
5. **Chồng Đĩa (Stack - PUSH và POP)**: Tưởng tượng con có một chồng đĩa ăn. 
   - **PUSH** là đặt một cái đĩa mới lên trên cùng.
   - **POP** là lấy cái đĩa trên cùng ra. Máy tính dùng cách này để tạm cất các số quan trọng đi rồi lấy lại sau.

---

## 🗺️ 2. Luồng hoạt động của trò chơi (Trò chơi diễn ra như thế nào?)

Trò chơi diễn ra qua các bước cực kỳ logic:

```mermaid
graph TD
    A[Bắt đầu Game] --> B[Xóa màn hình & Vẽ khung giao diện]
    B --> C[Lấy thời gian máy tính để tạo Số bí mật từ 00 đến 99]
    C --> D[Cho bé 5 mạng sống]
    D --> E[Hiển thị số mạng & Yêu cầu bé nhập số]
    E --> F{Bé có bấm ESC không?}
    F -- Có --> Z[Thoát Game an toàn]
    F -- Không --> G{Bé có nhập đủ 2 chữ số và nhấn Enter không?}
    G -- Nhập sai/Enter sớm --> H[Hiện lỗi, giữ nguyên mạng, bắt nhập lại]
    H --> E
    G -- Nhập đúng --> I[Đổi 2 chữ số thành số thực sự]
    I --> J[So sánh với Số bí mật]
    J --> K{Bằng nhau?}
    K -- Đúng --> L[Chúc mừng CHIẾN THẮNG!]
    K -- Sai --> M[Trừ 1 mạng & Đưa ra gợi ý]
    M --> N{Hết mạng chưa?}
    N -- Chưa --> E
    N -- Rồi --> O[Báo THUA & Hiện số bí mật]
    L --> P[Chờ bé bấm 1 phím bất kỳ rồi thoát]
    O --> P
    P --> Z
```

---

## 🔎 3. Giải thích chi tiết từng dòng code trong các file

Dự án của chúng ta được chia thành 5 file nhỏ giống như 5 hộp đồ chơi chuyên dụng. Chú sẽ giải thích chi tiết từng dòng trong mỗi file nhé!

---

### Hộp 1: [main.asm](file:///d:/New%20folder/nasm_pj/main.asm) - Người Chỉ Huy Trưởng
*Đây là nơi trò chơi bắt đầu, điều phối mọi hoạt động.*

```assembly
1: ; Game Doan So - NASM 16-bit .COM entry point
2: ; Build: nasm -f bin main.asm -o build\guess.com
```
> **Giải thích:** Đây là những dòng chú thích (có dấu `;` ở đầu). Máy tính sẽ bỏ qua dòng này. Nó chỉ để người đọc biết đây là file gì và cách dịch ra file game chạy được.

```assembly
4: bits 16
5: org 100h
```
> **Giải thích:** 
> - `bits 16`: Nói với máy tính là "Chúng ta chơi game ở chế độ 16-bit nhé" (phù hợp với máy tính cổ điển).
> - `org 100h`: Nói với hệ điều hành chừa ra 256 ô nhớ trống (100h trong hệ cơ số 16) ở đầu để làm phòng làm việc khi nạp game.

```assembly
7:     jmp start
```
> **Giải thích:** `jmp` là viết tắt của **Jump** (Nhảy). Lệnh này bảo chú rô-bốt CPU nhảy ngay đến chỗ nhãn `start` để làm việc, bỏ qua phần khai báo các hộp đồ chơi phụ ở dưới.

```assembly
9: %include "data.asm"
10: %include "ui.asm"
11: %include "io.asm"
12: %include "logic.asm"
```
> **Giải thích:** `%include` giống như trò chơi lắp ghép Lego. Nó lấy toàn bộ nội dung của các file `data.asm`, `ui.asm`, `io.asm`, `logic.asm` và gắn trực tiếp vào đây.

```assembly
14: start:
15:     push cs
16:     pop ds
17:     push cs
18:     pop es
```
> **Giải thích:** 
> - `start:` là nhãn đánh dấu điểm bắt đầu của trò chơi.
> - `push cs` và `pop ds`: Lấy địa chỉ nơi chứa mã lệnh của game (`cs` - Code Segment) và dán vào nơi chứa dữ liệu (`ds` - Data Segment). 
> - `push cs` và `pop es`: Tương tự, dán vào phân đoạn phụ (`es`). Việc này giúp chú rô-bốt tìm đúng nơi cất trữ dữ liệu của game.

```assembly
20:     call clear_screen
21:     call draw_layout
22:     call seed_secret
```
> **Giải thích:** `call` nghĩa là **Gọi điện**. 
> - `call clear_screen`: Gọi trợ lý đi lau bảng (xóa màn hình cho sạch).
> - `call draw_layout`: Gọi trợ lý vẽ khung trò chơi thật đẹp.
> - `call seed_secret`: Gọi rô-bốt tạo ra một số bí mật ngẫu nhiên.

```assembly
24:     mov cx, 5
25:     mov [lives], cl
26:     mov byte [game_status], 0
```
> **Giải thích:** 
> - `mov cx, 5`: Bỏ số 5 vào túi quần `cx` (Tượng trưng cho 5 mạng sống).
> - `mov [lives], cl`: Lấy phần thấp của túi `cx` (là `cl`, lúc này đang bằng 5) cất vào hộp nhớ `lives`.
> - `mov byte [game_status], 0`: Đặt trạng thái game trong hộp `game_status` về 0 (nghĩa là game đang chơi, chưa thắng chưa thua).

```assembly
28: game_loop:
29:     mov [lives], cl
30:     call update_lives_panel
31:     call show_prompt
32:     call read_guess
33:     jc exit_game
```
> **Giải thích:** Đây là **Vòng lặp chính của game** (`game_loop`):
> - `mov [lives], cl`: Lưu số mạng hiện tại vào hộp `lives`.
> - `call update_lives_panel`: Vẽ số mạng lên màn hình cho bé nhìn thấy.
> - `call show_prompt`: Đưa con trỏ nhấp nháy đến ô nhập số.
> - `call read_guess`: Đọc số bé đoán từ bàn phím.
> - `jc exit_game`: `jc` là **Jump if Carry** (Nhảy nếu cờ nhớ dựng lên). Nếu bé nhấn nút `ESC` khi nhập, hàm `read_guess` sẽ bật cờ nhớ lên, game lập tức nhảy tới `exit_game` để nghỉ chơi.

```assembly
35:     mov [guess_num], al
36:     call compare_guess
```
> **Giải thích:** 
> - `mov [guess_num], al`: Hàm đọc bàn phím trả về số bé đoán trong túi quần `al`. Dòng này cất số đó vào hộp `guess_num`.
> - `call compare_guess`: Gọi rô-bốt so sánh số bé đoán với số bí mật xem thế nào.

```assembly
38:     cmp byte [game_status], 1
39:     je win_game
```
> **Giải thích:** 
> - `cmp` là **Compare** (So sánh). So sánh trạng thái trong hộp `game_status` với số 1.
> - `je` là **Jump if Equal** (Nhảy nếu bằng). Nếu bằng 1 (nghĩa là bé đoán trúng rồi), nhảy ngay đến phần ăn mừng chiến thắng `win_game`.

```assembly
41:     dec cx
42:     mov [lives], cl
43:     cmp cx, 0
44:     je lose_game
```
> **Giải thích:** Nếu chưa thắng:
> - `dec cx`: **Decrease** (Giảm bớt). Trừ túi quần `cx` đi 1 (mất 1 mạng).
> - `mov [lives], cl`: Cập nhật lại số mạng mới vào hộp `lives`.
> - `cmp cx, 0`: So sánh xem số mạng trong túi `cx` đã về 0 chưa.
> - `je lose_game`: Nếu bằng 0 (hết mạng), nhảy đến phần báo thua `lose_game`.

```assembly
46:     jmp game_loop
```
> **Giải thích:** Nếu vẫn chưa thắng và vẫn còn mạng, nhảy quay lại đầu vòng lặp `game_loop` để bé đoán tiếp.

```assembly
48: win_game:
49:     call show_win
50:     jmp wait_and_exit
```
> **Giải thích:** Khi bé thắng: gọi hàm hiển thị chữ ăn mừng (`show_win`), rồi nhảy tới phần chờ thoát game.

```assembly
52: lose_game:
53:     call show_lose
54:     jmp wait_and_exit
```
> **Giải thích:** Khi bé thua: gọi hàm hiện thông báo thua cuộc và hiện số bí mật (`show_lose`), rồi nhảy tới phần chờ thoát game.

```assembly
56: wait_and_exit:
57:     call wait_key
```
> **Giải thích:** Đợi bé bấm một phím bất kỳ rồi mới tắt màn hình game (để bé kịp nhìn kết quả).

```assembly
59: exit_game:
60:     mov ax, 4C00h
61:     int 21h
```
> **Giải thích:** 
> - `mov ax, 4C00h`: Chuẩn bị mã lệnh `4Ch` trong túi `ah` để nói với DOS: "Tôi muốn đóng chương trình này".
> - `int 21h`: Rung chuông gọi DOS thực hiện việc đóng game và quay lại màn hình DOS đen xì một cách an toàn.

---

### Hộp 2: [data.asm](file:///d:/New%20folder/nasm_pj/data.asm) - Kho Chứa Đồ Chơi
*Đây là nơi duy nhất lưu trữ các biến số và dòng chữ hiển thị trong game. Không có lệnh chạy ở đây, chỉ có khai báo.*

```assembly
4: secret_num      db 0
5: guess_num       db 0
6: lives           db 5
7: game_status     db 0
8: last_hint       db 0
9: input_tens      db 0
10: input_ones      db 0
```
> **Giải thích:** `db` viết tắt của **Define Byte** (Tạo ra 1 ô nhớ kích thước 1 byte - đựng được số từ 0 đến 255).
> - `secret_num`: Nơi cất số bí mật cần tìm.
> - `guess_num`: Nơi cất số bé vừa đoán.
> - `lives`: Số lượt chơi còn lại (bắt đầu là 5).
> - `game_status`: Trạng thái game (0 là đang chơi, 1 là thắng).
> - `last_hint`: Gợi ý cuối cùng (để nhớ xem lần trước đoán lệch nhiều hay ít).
> - `input_tens`: Chữ số hàng chục bé gõ vào bàn phím.
> - `input_ones`: Chữ số hàng đơn vị bé gõ vào bàn phím.

```assembly
12: box_top         db '+------------------------------------------------------------+$'
13: box_blank       db '|                                                            |$'
14: title_line      db '|                  GAME DOAN SO - NASM 8086                  |$'
15: rule_line       db '|        Doan so tu 00 den 99. Ban co dung 5 luot choi.      |$'
16: esc_line        db '|        Nhan ESC bat ky luc nao de thoat ve DOS an toan.    |$'
17: sep_line        db '+------------------------------------------------------------+$'
```
> **Giải thích:** Đây là các dòng chữ dùng để vẽ nên chiếc khung trò chơi. Ký tự `$` ở cuối mỗi chuỗi giống như **dấu chấm hết câu** để báo cho hệ điều hành biết: "Hãy dừng in chữ tại đây".

```assembly
19: label_lives     db 'Luot con lai: $'
20: label_input     db 'Nhap so co 2 chu so [00..99]: $'
21: label_hint      db 'Goi y: $'
22: label_secret    db 'So bi mat la: $'
```
> **Giải thích:** Các nhãn hướng dẫn hiển thị trên màn hình.

```assembly
24: hint_equal      db 'CHINH XAC! Ban da tim ra so bi mat.$'
25: hint_big_far    db 'QUA LON! Hay giam xuong nhieu hon.$'
26: hint_big_near   db 'GAN DUNG ROI! Hoi lon mot chut.$'
27: hint_small_far  db 'QUA NHO! Hay tang len nhieu hon.$'
28: hint_small_near db 'GAN DUNG ROI! Hoi nho mot chut.$'
29: hint_input_err  db 'Chi nhap chu so 0..9. Loi nhap khong bi tru luot.$'
30: hint_enter_err  db 'Can nhap du 2 chu so truoc khi Enter.$'
```
> **Giải thích:** Các câu gợi ý thân thiện xuất hiện tùy thuộc vào số bé nhập vào gần đúng hay sai quá xa.

```assembly
32: win_line        db 'BAN THANG! Nhan phim bat ky de ket thuc.$'
33: lose_line       db 'HET LUOT! Nhan phim bat ky de ket thuc.$'
```
> **Giải thích:** Thông điệp khi kết thúc game.

```assembly
35: spaces_50       db '                                                  $'
36: spaces_20       db '                    $'
37: crlf            db 13, 10, '$'
```
> **Giải thích:**
> - `spaces_50` và `spaces_20`: Các khoảng trắng dùng để **xóa** các dòng chữ cũ bằng cách đè khoảng trắng lên.
> - `crlf`: Chứa hai ký tự đặc biệt là 13 (về đầu dòng) và 10 (xuống dòng mới) giúp con trỏ xuống hàng tiếp theo.

---

### Hộp 3: [ui.asm](file:///d:/New%20folder/nasm_pj/ui.asm) - Người Họa Sĩ Vẽ Giao Diện
*Tập tin này chứa các chức năng vẽ hình, in chữ lên màn hình và đặt vị trí con trỏ.*

```assembly
3: clear_screen:
4:     push ax
5:     push bx
6:     push cx
7:     push dx
```
> **Giải thích:** Để chuẩn bị lau bảng, họa sĩ cần dùng các túi quần `ax`, `bx`, `cx`, `dx`. Nhưng vì sợ làm mất các số bé đang lưu trong túi, họa sĩ tạm thời **cất các túi này vào Chồng Đĩa (Stack)** bằng lệnh `push`. Sau khi lau xong sẽ lấy lại.

```assembly
8:     mov ax, 0600h
9:     mov bh, 1Fh
10:     mov cx, 0000h
11:     mov dx, 184Fh
12:     int 10h
```
> **Giải thích:** Đây là câu thần chú xóa màn hình:
> - `mov ax, 0600h`: Lệnh cuộn màn hình lên toàn bộ (xóa sạch màn hình).
> - `mov bh, 1Fh`: Đặt màu sắc. `1` là màu nền xanh dương (Blue), `F` là màu chữ trắng (White).
> - `mov cx, 0000h`: Vị trí góc trên bên trái màn hình (dòng 0, cột 0).
> - `mov dx, 184Fh`: Vị trí góc dưới bên phải màn hình (dòng 24 - 18h, cột 79 - 4Fh).
> - `int 10h`: Rung chuông gọi trợ lý Màn Hình thực hiện xóa!

```assembly
13:     mov dh, 0
14:     mov dl, 0
15:     call set_cursor
```
> **Giải thích:** Đặt con trỏ chuột về dòng 0, cột 0 (góc trên cùng bên trái).

```assembly
16:     pop dx
17:     pop cx
18:     pop bx
19:     pop ax
20:     ret
```
> **Giải thích:** 
> - `pop` là lấy lại các giá trị thanh ghi cũ từ Chồng Đĩa trả về cho các túi quần y như ban đầu.
> - `ret` là viết tắt của **Return** (Quay về chỗ cũ sau khi làm xong nhiệm vụ).

```assembly
22: set_cursor:
23:     push ax
24:     push bx
25:     mov ah, 02h
26:     mov bh, 00h
27:     int 10h
28:     pop bx
29:     pop ax
30:     ret
```
> **Giải thích:** Đặt vị trí nhấp nháy của con trỏ trên màn hình:
> - Trợ lý màn hình cần `ah = 02h` để biết việc cần làm là đặt con trỏ.
> - `bh = 00h` là trang màn hình số 0.
> - Vị trí dòng được lấy từ `dh`, vị trí cột được lấy từ `dl`.
> - Rung chuông `int 10h` để dịch chuyển con trỏ.

```assembly
32: print_str:
33:     push ax
34:     mov ah, 09h
35:     int 21h
36:     pop ax
37:     ret
```
> **Giải thích:** In một dòng chữ dài ra màn hình:
> - Trợ lý DOS cần `ah = 09h` để biết nhiệm vụ là in chuỗi chữ.
> - Dòng chữ cần in phải được chỉ đường dẫn nằm trong túi `dx` từ trước.
> - Rung chuông `int 21h` để in dòng chữ lên màn hình.

```assembly
39: print_char:
40:     push ax
41:     push dx
42:     mov dl, al
43:     mov ah, 02h
44:     int 21h
45:     pop dx
46:     pop ax
47:     ret
```
> **Giải thích:** In **chỉ một chữ cái** ra màn hình:
> - Sao chép chữ cái từ túi `al` sang túi `dl`.
> - Đặt lệnh `ah = 02h` (in 1 ký tự).
> - Rung chuông `int 21h` để in ký tự đó ra.

```assembly
49: draw_layout:
```
> **Giải thích:** Hàm này vẽ chiếc khung màu trắng trên nền xanh dương. Nó đặt con trỏ liên tục ở các dòng 1, 2, 3, 4, 5 và in các chuỗi tương ứng như `box_top`, `title_line`, `rule_line`, `esc_line`, `sep_line` đã định nghĩa trong file dữ liệu. Nó cũng in các chữ tiêu đề tĩnh như `Luot con lai:`, `Nhap so co 2 chu so...`.

```assembly
111: update_lives_panel:
112:     push ax
113:     push dx
114:     mov dh, 7
115:     mov dl, 27
116:     call set_cursor
117:     mov al, [lives]
118:     add al, '0'
119:     call print_char
120:     mov al, ' '
121:     call print_char
122:     pop dx
123:     pop ax
124:     ret
```
> **Giải thích:** Vẽ số mạng sống còn lại lên màn hình:
> - Nhảy tới dòng 7, cột 27.
> - Lấy số mạng sống từ hộp `lives` bỏ vào túi `al`.
> - `add al, '0'`: Máy tính không hiểu số 5 để vẽ ra chữ "5". Chúng ta phải cộng thêm ký tự `'0'` (mã ASCII là 48) để biến số 5 thành nét vẽ hình số "5".
> - Gọi `print_char` để in hình số đó lên, sau đó in thêm một khoảng trắng để xóa dấu vết số cũ.

```assembly
126: show_prompt:
127:     push dx
128:     mov dh, 9
129:     mov dl, 42
130:     call set_cursor
131:     mov dx, spaces_20
132:     call print_str
133:     mov dh, 9
134:     mov dl, 42
135:     call set_cursor
136:     pop dx
137:     ret
```
> **Giải thích:** Tạo ô trống để bé nhập số:
> - Di chuyển tới ô nhập số ở dòng 9, cột 42.
> - In đè 20 khoảng trắng (`spaces_20`) lên để xóa số bé vừa nhập lượt trước.
> - Di chuyển ngược lại dòng 9, cột 42 để con trỏ sẵn sàng nhấp nháy đợi bé gõ.

```assembly
139: clear_hint:
```
> **Giải thích:** Xóa thông báo gợi ý cũ ở dòng 11, cột 19 bằng cách in đè 50 khoảng trắng (`spaces_50`).

```assembly
152: show_input_error:
```
> **Giải thích:** Hiện thông báo: *"Bé chỉ được nhập số từ 0 đến 9 thôi nhé!"* lên vùng gợi ý khi bé lỡ gõ chữ cái.

```assembly
160: show_enter_error:
```
> **Giải thích:** Hiện thông báo: *"Bé phải gõ đủ 2 chữ số rồi mới được nhấn Enter nhé!"* khi bé nhấn Enter quá sớm.

```assembly
168: show_hint:
```
> **Giải thích:** Đọc số gợi ý từ hộp `last_hint` để biết lần đoán này thế nào:
> - Bằng 1: hiện `hint_equal` (Đoán trúng rồi!).
> - Bằng 2: hiện `hint_big_far` (Quá lớn rồi, giảm nhiều đi).
> - Bằng 3: hiện `hint_big_near` (Hơi lớn tí thôi, gần đúng rồi).
> - Bằng 4: hiện `hint_small_far` (Quá nhỏ rồi, tăng nhiều đi).
> - Khác: hiện `hint_small_near` (Hơi nhỏ tí thôi).

```assembly
197: show_win:
```
> **Giải thích:** Hiện chữ *"Bé thắng rồi!"* lên màn hình.

```assembly
205: show_lose:
```
> **Giải thích:** Hiện chữ *"Hết lượt mất rồi!"* và tiết lộ số bí mật cho bé biết bằng cách lấy số trong hộp `secret_num` rồi gọi hàm `print_two_digits` để in ra.

```assembly
222: print_two_digits:
223:     push ax
224:     push bx
225:     mov ah, 0
226:     mov bl, 10
227:     div bl
228:     add al, '0'
229:     call print_char
230:     mov al, ah
231:     add al, '0'
232:     call print_char
233:     pop bx
234:     pop ax
235:     ret
```
> **Giải thích:** In số có 2 chữ số (ví dụ số 42):
> - `mov ah, 0` và `mov bl, 10`: Chuẩn bị phép chia cho 10.
> - `div bl`: Thực hiện chia số đó cho 10. Kết quả là: hàng chục nằm ở túi `al` (ví dụ 4), số dư hàng đơn vị nằm ở túi `ah` (ví dụ 2).
> - Cộng với kí tự `'0'` để biến thành chữ vẽ được, rồi in lần lượt chữ số hàng chục và chữ số hàng đơn vị ra màn hình.

```assembly
237: wait_key:
238:     push ax
239:     mov ah, 08h
240:     int 21h
241:     pop ax
242:     ret
```
> **Giải thích:** Đợi bé nhấn một phím bất kỳ bằng ngắt DOS `ah = 08h` (đọc phím không hiển thị lên màn hình).

---

### Hộp 4: [io.asm](file:///d:/New%20folder/nasm_pj/io.asm) - Tai Nghe Nhận Thông Tin Từ Bé
*Tập tin này chịu trách nhiệm lắng nghe bàn phím khi bé gõ số.*

```assembly
3: read_guess:
4:     push bx
5:     push dx
```
> **Giải thích:** Bắt đầu hàm đọc số đoán của bé.

```assembly
7: .first_digit:
8:     call read_key
9:     jc .escape
10:     cmp al, 13
11:     je .enter_too_soon
12:     call is_digit
13:     jnc .bad_first
14:     mov [input_tens], al
```
> **Giải thích:** Đọc chữ số đầu tiên (hàng chục):
> - `call read_key`: Lắng nghe phím bé bấm.
> - `jc .escape`: Nếu bé nhấn phím `ESC`, thoát luôn.
> - `cmp al, 13` và `je .enter_too_soon`: Nếu bé nhấn Enter (mã ASCII 13) ngay khi chưa nhập chữ số nào, nhảy tới báo lỗi.
> - `call is_digit`: Kiểm tra xem phím vừa bấm có phải là từ '0' đến '9' không.
> - `jnc .bad_first`: `jnc` là **Jump if Not Carry** (Nhảy nếu không có cờ nhớ). Nếu không phải là chữ số, nhảy tới phần xử lý gõ sai `.bad_first`.
> - `mov [input_tens], al`: Nếu đúng là chữ số, lưu chữ số hàng chục này vào hộp `input_tens`.

```assembly
16: .second_digit:
17:     call read_key
18:     jc .escape
19:     cmp al, 13
20:     je .enter_too_soon
21:     call is_digit
22:     jnc .bad_second
23:     mov [input_ones], al
```
> **Giải thích:** Đọc chữ số thứ hai (hàng đơn vị) hoàn toàn tương tự như chữ số đầu tiên, sau đó lưu vào hộp `input_ones`.

```assembly
25: .confirm:
26:     call read_key
27:     jc .escape
28:     cmp al, 13
29:     je .convert
30:     call show_input_error
31:     call show_prompt
32:     jmp .first_digit
```
> **Giải thích:** Chờ bé nhấn Enter để xác nhận:
> - Sau khi gõ đủ 2 chữ số, bé bắt buộc phải nhấn Enter.
> - `cmp al, 13` và `je .convert`: Nếu đúng là Enter, nhảy tới phần chuyển đổi `.convert`.
> - Nếu bé gõ linh tinh phím thứ ba không phải Enter, báo lỗi gõ sai và bắt đầu lại từ đầu `.first_digit`.

```assembly
34: .convert:
35:     mov al, [input_tens]
36:     sub al, '0'
37:     mov bl, 10
38:     mul bl
39:     mov bl, [input_ones]
40:     sub bl, '0'
41:     add al, bl
42:     clc
43:     jmp .done
```
> **Giải thích:** Chuyển đổi 2 chữ số dạng chữ viết thành số thực sự để tính toán:
> - `sub al, '0'`: Đổi ký tự hàng chục (ví dụ chữ '4') thành số 4 thực sự.
> - `mul bl` (với `bl = 10`): Nhân số hàng chục với 10 (4 * 10 = 40).
> - `sub bl, '0'`: Đổi ký tự hàng đơn vị (ví dụ chữ '2') thành số 2 thực sự.
> - `add al, bl`: Cộng hai số lại (40 + 2 = 42). Lúc này số 42 nằm trong túi quần `al`.
> - `clc` là **Clear Carry** (Xóa cờ nhớ) để báo hiệu: "Đã nhập thành công tốt đẹp!".

```assembly
45: .bad_first:
46:     call erase_last_char
47:     call show_input_error
48:     call show_prompt
49:     jmp .first_digit
```
> **Giải thích:** Nếu bé gõ sai ở chữ số đầu tiên:
> - Xóa ký tự gõ sai khỏi màn hình (`call erase_last_char`).
> - Hiện dòng chữ báo lỗi gõ sai.
> - Reset lại vị trí nhập và nhảy về đợi bé gõ lại từ đầu chữ số thứ nhất.
> - *Đặc biệt: Lỗi này không làm mất mạng chơi của bé đâu nhé!*

```assembly
51: .bad_second:
```
> **Giải thích:** Xử lý tương tự khi bé gõ sai chữ số thứ hai.

```assembly
57: .enter_too_soon:
58:     call show_enter_error
59:     call show_prompt
60:     jmp .first_digit
```
> **Giải thích:** Nếu bé nhấn Enter quá sớm khi chưa gõ đủ 2 chữ số: Hiện lỗi Enter sớm và cho nhập lại từ đầu.

```assembly
62: .escape:
63:     stc
```
> **Giải thích:** Nếu bé bấm nút `ESC` để muốn nghỉ chơi, bật cờ nhớ (`stc` - Set Carry) lên để báo cho chương trình chính biết bé muốn thoát.

```assembly
65: .done:
66:     pop dx
67:     pop bx
68:     ret
```
> **Giải thích:** Khôi phục các túi quần cũ và quay trở lại.

```assembly
70: read_key:
71:     mov ah, 01h
72:     int 21h
73:     cmp al, 1Bh
74:     je .esc
75:     clc
76:     ret
77: .esc:
78:     stc
79:     ret
```
> **Giải thích:** Hàm đọc 1 phím bé nhấn có hiện phím đó lên màn hình (`ah = 01h`). Nếu phím bấm là `ESC` (mã ASCII là 1Bh), bật cờ nhớ để báo hiệu muốn thoát.

```assembly
81: is_digit:
82:     cmp al, '0'
83:     jb .no
84:     cmp al, '9'
85:     ja .no
86:     stc
87:     ret
88: .no:
89:     clc
90:     ret
```
> **Giải thích:** Kiểm tra xem ký tự trong túi `al` có phải là chữ số từ `'0'` đến `'9'` hay không.
> - `jb` là **Jump if Below** (Nhảy nếu nhỏ hơn): Nếu nhỏ hơn `'0'`, nhảy tới `.no` (không phải số).
> - `ja` là **Jump if Above** (Nhảy nếu lớn hơn): Nếu lớn hơn `'9'`, nhảy tới `.no`.
> - Nếu đúng là số: đặt cờ nhớ (`stc`) báo Đúng. Nếu sai: xóa cờ nhớ (`clc`) báo Sai.

```assembly
92: erase_last_char:
93:     push ax
94:     push dx
95:     mov dl, 08h
96:     mov ah, 02h
97:     int 21h
98:     mov dl, ' '
99:     mov ah, 02h
100:     int 21h
101:     mov dl, 08h
102:     mov ah, 02h
103:     int 21h
104:     pop dx
105:     pop ax
106:     ret
```
> **Giải thích:** Hàm tẩy ký tự gõ sai trên màn hình:
> - In ký tự lùi con trỏ (Back space - mã ASCII 8) để con trỏ lùi lại 1 ô.
> - In ký tự khoảng trắng `' '` để đè lên xóa ký tự sai đi.
> - Lùi con trỏ lại 1 ô lần nữa để sẵn sàng viết ký tự mới thay thế.

---

### Hộp 5: [logic.asm](file:///d:/New%20folder/nasm_pj/logic.asm) - Trọng Tài Phân Xử
*Tập tin này phụ trách phần toán học của game: tạo số bí mật ngẫu nhiên và so sánh kết quả.*

```assembly
3: seed_secret:
4:     push ax
5:     push bx
6:     push cx
7:     push dx
```
> **Giải thích:** Cất tạm các thanh ghi chuẩn bị tạo số bí mật.

```assembly
8: %ifdef TEST_SECRET
9:     mov byte [secret_num], TEST_SECRET
```
> **Giải thích:** Phần này dành cho lúc kiểm tra game. Nếu các chú lập trình viên cấu hình trước một số cụ thể (ví dụ 42), số bí mật sẽ lấy luôn số đó để dễ thử nghiệm.

```assembly
11:     mov ah, 00h
12:     int 1Ah
```
> **Giải thích:** Nếu chơi thật:
> - Gọi trợ lý Đồng Hồ Hệ Thống (`ah = 00h`, ngắt `int 1Ah`). Trợ lý này sẽ trả về số tích tắc đồng hồ chạy từ khi bật máy tính đến giờ vào cặp túi quần `cx:dx`. 

```assembly
13:     mov ax, dx
14:     xor dx, dx
15:     mov bx, 100
16:     div bx
17:     mov [secret_num], dl
```
> **Giải thích:** 
> - Lấy số tích tắc ở túi `dx` bỏ vào túi `ax`.
> - `xor dx, dx`: Xóa sạch túi `dx` về 0 để chuẩn bị làm phép chia.
> - `div bx` (với `bx = 100`): Chia số tích tắc cho 100.
> - Số dư của phép chia luôn nằm trong khoảng từ 0 đến 99 và nằm trong túi `dl`. Lấy số dư này cất vào hộp `secret_num` làm số bí mật. Vì đồng hồ chạy cực kỳ nhanh nên số dư này hoàn toàn ngẫu nhiên và không đoán trước được!

```assembly
25: compare_guess:
```
> **Giải thích:** Bắt đầu hàm so sánh số bé đoán với số bí mật.

```assembly
28:     mov al, [guess_num]
29:     mov bl, [secret_num]
30:     cmp al, bl
31:     je .equal
32:     ja .guess_bigger
```
> **Giải thích:** 
> - Lấy số đoán từ hộp `guess_num` vào túi `al`.
> - Lấy số bí mật từ hộp `secret_num` vào túi `bl`.
> - So sánh 2 số này:
>   - `je .equal`: Nhảy tới nhãn `.equal` nếu đoán trúng hoàn toàn.
>   - `ja .guess_bigger`: `ja` là **Jump if Above** (Nhảy nếu lớn hơn): Nhảy tới nhãn `.guess_bigger` nếu bé đoán số to hơn số bí mật.
>   - Nếu không rơi vào 2 trường hợp trên, nghĩa là bé đoán số nhỏ hơn số bí mật, tự động chảy xuống nhãn `.guess_smaller`.

```assembly
34: .guess_smaller:
35:     mov ah, bl
36:     sub ah, al
37:     cmp ah, 10
38:     ja .small_far
39:     mov byte [last_hint], 5
40:     jmp .hint
41: .small_far:
42:     mov byte [last_hint], 4
43:     jmp .hint
```
> **Giải thích:** Khi bé đoán số nhỏ hơn số bí mật:
> - Tính xem khoảng cách lệch nhau bao nhiêu đơn vị bằng phép trừ `sub ah, al` (lấy số bí mật trừ đi số đoán).
> - `cmp ah, 10` và `ja .small_far`: So sánh khoảng cách lệch với 10. Nếu lệch nhiều hơn 10 đơn vị, đặt mã gợi ý `last_hint` là 4 (Quá nhỏ!).
> - Nếu lệch từ 10 đơn vị trở xuống, đặt mã gợi ý `last_hint` là 5 (Gần đúng rồi, hơi nhỏ một chút!).

```assembly
45: .guess_bigger:
46:     mov ah, al
47:     sub ah, bl
48:     cmp ah, 10
49:     ja .big_far
50:     mov byte [last_hint], 3
51:     jmp .hint
52: .big_far:
53:     mov byte [last_hint], 2
54:     jmp .hint
```
> **Giải thích:** Khi bé đoán số lớn hơn số bí mật:
> - Tương tự như trên, tính khoảng cách lệch bằng phép trừ lấy số đoán trừ số bí mật.
> - Nếu lệch hơn 10 đơn vị, đặt mã gợi ý `last_hint` là 2 (Quá lớn!).
> - Nếu lệch từ 10 đơn vị trở xuống, đặt mã gợi ý `last_hint` là 3 (Gần đúng rồi, hơi lớn một chút!).

```assembly
56: .equal:
57:     mov byte [game_status], 1
58:     mov byte [last_hint], 1
```
> **Giải thích:** Khi bé đoán trúng phóc:
> - Đặt trạng thái game `game_status` bằng 1 để báo chiến thắng.
> - Đặt mã gợi ý `last_hint` bằng 1 (Đúng chính xác!).

```assembly
60: .hint:
61:     call show_hint
```
> **Giải thích:** Cuối cùng, gọi họa sĩ giao diện hiển thị câu gợi ý tương ứng lên màn hình để bé đọc và điều chỉnh cho lượt sau.

---

## 🛠️ 4. Khám phá các món đồ chơi mới (Các tính năng mở rộng)

Chào bé! Ngoài các phần cơ bản trên, chúng ta vừa trang bị thêm 3 món bảo bối cực kỳ xịn sò cho trò chơi của mình đấy. Hãy cùng chú khám phá cách chúng hoạt động nhé!

### Bảo bối 1: Giao diện Menu chính & Trang Hướng dẫn (Main Menu & Instructions)
Để bé có thể tự do lựa chọn trò chơi mình thích, chú đã dựng lên một **Menu chính** ở đầu game:
* **Hàm `draw_menu` (trong [ui.asm](file:///d:/New%20folder/nasm_pj/ui.asm)):** Vẽ một chiếc hộp bảng hiệu lớn giữa màn hình, liệt kê 4 sự lựa chọn.
* **Hàm `read_menu_choice` (trong [io.asm](file:///d:/New%20folder/nasm_pj/io.asm)):** 
  - Thay vì dùng cách nhập thông thường gõ phím nào hiện phím đó, hàm này dùng ngắt đọc phím không hiển thị (`ah = 08h`).
  - Chú rô-bốt sẽ im lặng lắng nghe. Nếu bé bấm phím không hợp lệ (như chữ 'A', 'B'), rô-bốt sẽ lờ đi và không in gì lên màn hình (giúp giao diện luôn sạch sẽ).
  - Khi bé bấm đúng phím từ `1` đến `4`, rô-bốt mới in ra màn hình và phản hồi.
* **Hàm `draw_instructions` (trong [ui.asm](file:///d:/New%20folder/nasm_pj/ui.asm)):** Vẽ một bảng hướng dẫn luật chơi chi tiết cho cả hai chế độ, rồi đợi bé bấm một phím bất kỳ (`call wait_key`) để quay lại Menu.

---

### Bảo bối 2: Tính năng "Chơi lại" (Play Again)
Bình thường khi chơi xong một ván, game sẽ tắt đi và quay lại màn hình DOS đen xì. Để bé chơi được nhiều lần thoải mái hơn, chú đã chế tạo thêm hàm **`ask_play_again`** (trong [io.asm](file:///d:/New%20folder/nasm_pj/io.asm)):
* Rô-bốt sẽ in ra câu hỏi dưới khung game: `Ban co muon choi lai? (Y/N): `
* Rô-bốt chỉ chấp nhận các phím `Y` (Yes - chơi tiếp), `N` (No - dừng lại) hoặc `ESC`.
* Nếu bé chọn `Y`: Rô-bốt sẽ xóa cờ nhớ (`clc`), báo hiệu cho chương trình chính reset mạng về 5, sinh số bí mật mới và chơi tiếp chế độ đó.
* Nếu bé chọn `N` hoặc bấm `ESC`: Rô-bốt sẽ đặt cờ nhớ (`stc`), đưa bé quay trở về Menu chính.

---

### Bảo bối 3: Chế độ chơi Bò & Bê đầy trí tuệ (Bulls & Cows)
Đây là chế độ đoán số siêu thú vị! Bé cần đoán một số có 2 chữ số khác nhau hoàn toàn.
* **Hàm `seed_secret_bulls_cows` (trong [logic.asm](file:///d:/New%20folder/nasm_pj/logic.asm)):**
  - Sinh số ngẫu nhiên từ clock hệ thống.
  - Tách số thành 2 chữ số riêng lẻ (hàng chục `AL` và hàng đơn vị `AH`) bằng phép chia cho 10 (`div bl`).
  - Nếu phát hiện số trùng nhau (như `33`, `88` có hàng chục bằng hàng đơn vị), rô-bốt sẽ lập tức từ chối và **tự động sinh số khác** cho đến khi được 2 chữ số khác nhau mới thôi.
* **Hàm `compare_bulls_cows` (trong [logic.asm](file:///d:/New%20folder/nasm_pj/logic.asm)) - Thuật toán so sánh chính:**
  - Tách chữ số hàng chục và hàng đơn vị của cả Số đoán (`guess_tens`, `guess_ones`) và Số bí mật (`secret_tens`, `secret_ones`).
  - **Kiểm tra chữ số hàng chục của Số đoán:**
    - So với hàng chục số bí mật: Nếu trùng nhau $\rightarrow$ Cộng 1 **Bull** (Đúng số, đúng chỗ).
    - So với hàng đơn vị số bí mật: Nếu trùng nhau $\rightarrow$ Cộng 1 **Cow** (Đúng số, sai chỗ).
  - **Kiểm tra chữ số hàng đơn vị của Số đoán:**
    - So với hàng đơn vị số bí mật: Nếu trùng nhau $\rightarrow$ Cộng 1 **Bull**.
    - So với hàng chục số bí mật: Nếu trùng nhau $\rightarrow$ Cộng 1 **Cow**.
  - Nếu số **Bulls bằng 2**: Bé đã đoán trúng hoàn toàn cả 2 chữ số $\rightarrow$ Thắng game!
  - Nếu chưa đủ 2 Bulls: Rô-bốt gọi hàm `show_hint` để in gợi ý dạng `X Bull, Y Cow` để bé suy luận tiếp.

---

## 🌟 Tóm tắt bài học mở rộng

Qua việc nâng cấp này, bé đã học thêm được:
- Cách thiết kế **luồng điều hướng (Routing)** phức tạp hơn bằng các lệnh nhảy trong `main.asm`.
- Cách sử dụng ngắt **`AH=08h`** để tạo giao diện nhập liệu bảo mật, chống phím rác.
- Cách triển khai một thuật toán so sánh logic thông minh (Bulls & Cows) bằng việc kết hợp so sánh điều kiện (`cmp`) và rẽ nhánh.

Hãy tiếp tục tự tin khám phá thế giới lập trình Assembly nhé! Chúc bé học thật vui! 💻✨🚀
