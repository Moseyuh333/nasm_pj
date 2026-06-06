# Ke hoach trien khai Game Doan So bang NASM

## 1. Muc tieu

Xay dung game doan so theo dung SRS bang hop ngu NASM 16-bit, xuat file `.COM`, chay trong DOSBox/emu8086 hoac moi truong DOS tuong thich.

## 2. Phan ra module

| Module | Vai tro | Diem SRS dap ung |
|---|---|---|
| `main.asm` | Khoi tao `DS/ES`, dieu phoi vong lap game, xu ly thang/thua/thoat | YCCN-01, YCCN-05, YCCN-06 |
| `data.asm` | Noi duy nhat khai bao bien, chuoi UI va tai nguyen | 4.3.1 Data Isolation |
| `ui.asm` | Ve khung console, dat con tro, in chuoi, hien thi goi y | YCCN-02, YCCN-04 |
| `io.asm` | Doc phim, loc 2 chu so, bao toan luot khi nhap sai, ESC | 4.2.2, YCCN-02, YCCN-06 |
| `logic.asm` | Sinh so bi mat bang `INT 1Ah`, so sanh bang `CMP`, phan loai goi y | YCCN-01, YCCN-03, YCCN-04 |

## 3. Luong xu ly chinh

1. `main.asm` nhay qua vung data, nap `DS=CS`, `ES=CS`.
2. Goi `clear_screen`, `draw_layout`, `seed_secret`.
3. Gan `CX = 5`, dong thoi chep `CL` vao `lives` de UI hien thi.
4. Moi vong lap:
   - Cap nhat so luot con lai.
   - Xoa vung nhap cu va dat con tro vao o nhap.
   - `read_guess` chi tra ve khi nhap du 2 chu so va Enter.
   - Neu nhan ESC, thoat bang `INT 21h/AH=4Ch`.
   - `compare_guess` cap nhat goi y.
   - Doan sai moi `DEC CX`; bien `lives` chi la ban sao 1 byte de hien thi.
5. Het luot thi hien so bi mat; doan dung thi hien thong bao thang.

## 4. Quy tac ky thuat da cau hinh

- File dich chinh: `main.asm`.
- Lenh build: `nasm -f bin main.asm -o build\guess.com`.
- `scripts\build.ps1` uu tien NASM MSYS2 tai `D:\msys64\usr\bin\nasm.exe`, neu khong co thi tu tai NASM portable.
- `scripts\check_project.ps1` kiem tra module con khong khai bao `DB/DW/DD/DQ/EQU`.
- Tat ca procedure con co `push/pop` voi thanh ghi bi su dung, tru cac procedure co chu dich tra ket qua qua `AL` hoac co trang thai carry flag.

## 5. Thiet ke UI/UX console

- Man hinh co khung ASCII ro rang, tieu de, luat choi va huong dan ESC.
- Vung trang thai hien thi luot con lai.
- Vung nhap co toa do co dinh, chi nhan 2 chu so.
- Vung goi y rieng, duoc xoa truoc khi in noi dung moi de tranh chu cu con sot.
- Loi nhap duoc bao ngay va khong tru luot.

## 6. Kiem thu

Da thuc hien:

- Kiem tra cau truc module bang `scripts\check_project.ps1`.
- Build thanh cong bang NASM MSYS2 2.16.03.
- Tao file `build\guess.com`.

Can kiem thu thu cong them trong DOSBox/emu8086:

- Nhap chu cai hoac ky tu dac biet: khong tru luot.
- Nhan Enter khi chua du 2 chu so: khong tru luot.
- Nhap so lon/nhỏ/gan dung: goi y dung.
- Nhan ESC trong luc nhap: thoat ngay.
- Choi het 5 luot: hien so bi mat.

## 7. Ghi chu tu Google Doc cap nhat

Tai lieu Google Doc co mot diem khong thong nhat: muc 4.1 va 4.2.1 yeu cau 5 luot co dinh, nhung muc 5.1 lai ghi "10 luot doan". Ban hien tai uu tien muc yeu cau chi tiet 4.1/4.2.1 nen giu `CX = 5`. Neu nhom chot doi sang 10 luot, chi can doi dong `mov cx, 5` trong `main.asm` va cap nhat chuoi huong dan.
