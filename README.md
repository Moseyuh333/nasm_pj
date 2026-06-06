# Game Doan So - NASM 8086

Du an trien khai game doan so theo SRS: chuong trinh `.COM` 16-bit, chia module `main.asm`, `data.asm`, `ui.asm`, `io.asm`, `logic.asm`, su dung NASM va ngat DOS/BIOS.

## Chuc nang

- Sinh so bi mat trong mien `00..99` bang `INT 1Ah`.
- Nguoi choi co 5 luot doan.
- Nhap dung 2 chu so, xac nhan bang Enter.
- Ky tu khong phai so hoac Enter qua som khong bi tru luot.
- Goi y theo khoang cach: qua lon, qua nho, gan dung.
- ESC thoat ngay bang `INT 21h/AH=4Ch`.
- UI console co khung, vung trang thai, vung nhap va vung goi y.

## Yeu cau moi truong

- NASM 3.x hoac 2.x. Neu chua co NASM trong PATH, `scripts\build.ps1` se tai NASM portable vao `.tools`.
- DOSBox, emu8086, hoac moi truong DOS tuong thich de chay file `.COM`.

Trang NASM chinh thuc hien cong bo ban stable 3.01, nhung source nay chi dung cu phap NASM pho thong nen van phu hop voi NASM 2.x.

## Build

```powershell
.\scripts\build.ps1
```

Lenh NASM tuong duong:

```powershell
nasm -f bin main.asm -o build\guess.com
```

## Chay

Mo DOSBox/emu8086 va chay file:

```text
build\guess.com
```

Neu dung DOSBox:

```text
mount c "D:\New folder\nasm_pj\build"
c:
guess.com
```

Neu da cai DOSBox Staging tren Windows:

```powershell
.\scripts\run_dosbox.ps1
```

## Test

```powershell
.\scripts\test.ps1
```

Script test build ban production va ban test co `TEST_SECRET=42`, sau do chay smoke test trong DOSBox cho ESC, thang, nhap loi khong tru luot, Enter qua som va thua sau 5 luot.

## Quy uoc module

- `data.asm`: noi duy nhat khai bao `DB`, `DW`, `EQU`.
- `ui.asm`: ve giao dien, in chuoi, dat con tro.
- `io.asm`: doc phim, loc ky tu, bao toan luot khi nhap sai.
- `logic.asm`: sinh so va so sanh.
- `main.asm`: nap DS/ES, dieu phoi vong lap game.

Tat ca procedure trong module con co cap `push/pop` cho thanh ghi minh su dung.
