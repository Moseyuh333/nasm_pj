# Bien ban kiem tra yeu cau SRS

Ngay kiem tra: 2026-06-06

## Ket qua tong quan

| Yeu cau | Trang thai | Bang chung |
|---|---|---|
| Chuong trinh `.COM` 16-bit, co `ORG 100h` | Dat | `main.asm`, build ra `build\guess.com` |
| Su dung NASM | Dat | Build thanh cong bang `D:\msys64\usr\bin\nasm.exe` |
| Chia module `main.asm`, `data.asm`, `ui.asm`, `io.asm`, `logic.asm` | Dat | `main.asm` include du 4 module con |
| Du lieu tap trung o `data.asm` | Dat | `scripts\check_project.ps1` pass, module con khong co `DB/DW/DD/DQ/EQU` |
| Bien trang thai 1 byte | Dat | `secret_num`, `guess_num`, `lives` khai bao `db` |
| Sinh so bi mat `[00..99]` bang `INT 1Ah` va chia 100 | Dat | `logic.asm::seed_secret` |
| 5 luot choi co dinh | Dat | `CX = 5`, `lives` chi la ban sao hien thi, doan sai moi `dec cx` |
| Nhap toi da 2 chu so bang `INT 21h/AH=01h` | Dat | `io.asm::read_key` |
| Ky tu phi so khong tru luot | Dat, da test | `invalid_then_win` pass |
| Enter khi chua du 2 chu so khong tru luot | Dat, da test | `enter_too_soon_then_win` pass |
| ESC thoat khan cap | Dat, da test | `esc` pass |
| So sanh bang `CMP`, goi y lon/nho/gan dung | Dat | `logic.asm::compare_guess` |
| UI/UX console co khung, trang thai, nhap, goi y | Dat | `ui.asm::draw_layout`, `show_prompt`, `show_hint` |
| Procedure bao toan thanh ghi bang `push/pop` | Dat theo code | Module con boc thanh ghi su dung; `CX` cua vong lap chinh duoc bao toan qua cac call |

## Lenh da chay

```powershell
.\scripts\check_project.ps1
.\scripts\build.ps1 -NasmPath 'D:\msys64\usr\bin\nasm.exe'
.\scripts\test.ps1
```

Ket qua:

- `Project structure checks passed.`
- `Built D:\New folder\nasm_pj\build\guess.com`
- `PASS esc`
- `PASS win_first_try`
- `PASS invalid_then_win`
- `PASS enter_too_soon_then_win`
- `PASS lose_after_five`
- `All tests passed.`
- File `.COM`: `D:\New folder\nasm_pj\build\guess.com`.

## Kiem thu DOSBox

Da cai DOSBox Staging 0.82.2 bang `winget` va test nhanh bang cach truyen chuoi phim vao game:

```text
PASS esc
PASS win_first_try
PASS invalid_then_win
PASS enter_too_soon_then_win
PASS lose_after_five
```

Dieu nay xac nhan chuong trinh khoi dong duoc trong DOSBox, nhanh ESC thoat an toan, loi nhap khong lam mat luot, va dieu kien thang/thua deu ket thuc duoc.

## Viec nen test thu cong tren man hinh

Can mo game bang:

```powershell
.\scripts\run_dosbox.ps1
```

Sau do test cac ca:

- Nhap chu cai: hien bao loi, khong tru luot.
- Nhan Enter khi chua du 2 chu so: hien bao loi, khong tru luot.
- Nhap 2 chu so va Enter: co goi y.
- Nhan ESC khi dang o man hinh nhap: thoat ngay.
- Choi het 5 luot sai: hien man hinh thua va so bi mat.

## Ghi chu ve Google Doc cap nhat

Google Doc cap nhat co mot diem mau thuan:

- Muc 4.1/YCCN-01 va 4.2.1 yeu cau 5 luot choi co dinh.
- Muc 5.1 lai ghi cap 10 luot doan.

Ban code hien tai uu tien muc dac ta yeu cau va rang buoc ky thuat nen giu 5 luot. Neu giang vien hoac nhom chot theo muc 5.1, doi `mov cx, 5` thanh `mov cx, 10` trong `main.asm` va sua UI hien thi so luot sang 2 chu so.
