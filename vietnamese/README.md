# Mẫu CV Harvard College bằng tiếng Việt (LaTeX)

[English](../README.md) | **Tiếng Việt**

[![Mở trong Overleaf](https://img.shields.io/badge/M%E1%BB%9F%20trong-Overleaf-47A141?logo=overleaf&logoColor=white)](https://www.overleaf.com/docs?snip_uri=https%3A%2F%2Fraw.githubusercontent.com%2Fbatthanhvan%2Fharvard-resume-latex%2Fmaster%2Fvietnamese%2Fmain.tex&snip_name=harvard-resume-latex-vi&engine=pdflatex)

Phần bổ trợ của repo: cùng bố cục với bản tiếng Anh, khổ A4, dùng pdfLaTeX và font TeX Gyre Heros (gần giống Arial, có sẵn tiếng Việt).

![Xem trước mẫu CV tiếng Việt](preview.png)

> **Không chính thức.** Dự án này không do Harvard University thực hiện hay bảo trợ.

## Cách 1: Overleaf (dễ nhất)

1. Bấm **Mở trong Overleaf** ở trên và đăng nhập.
2. Thay chữ mẫu bằng thông tin của bạn.
3. Bấm **Recompile**, rồi tải PDF về.

Nếu nút không chạy: tải [`main.tex`](main.tex) về, rồi trên Overleaf chọn **New Project → Upload Project**.

## Cách 2: Trên máy tính

Cài [MiKTeX](https://miktex.org/download) (Windows), [MacTeX](https://tug.org/mactex/) (macOS), hoặc trên Ubuntu / Debian:

```sh
sudo apt install texlive-latex-extra texlive-fonts-recommended texlive-lang-other
```

Sau đó, ở thư mục gốc của repo, chạy lệnh sau để tạo `vietnamese/main.pdf`:

| Hệ điều hành | Lệnh |
|---|---|
| Windows | `.\build.cmd vi` |
| macOS / Linux | `sh build.sh vi` |

## Lỗi thường gặp

| Hiện tượng | Cách xử lý |
|---|---|
| Lỗi `Unicode character` ở chữ có dấu | Chữ được dán ở dạng dấu rời (thường từ PDF hoặc macOS): gõ lại chữ đó |
| Lỗi khi có `%`, `&`, `$`, `#`, `_` | Thêm `\` phía trước, ví dụ `20\%` |
| Địa điểm hoặc thời gian bị xuống dòng | Nới cột bên phải: `\entry[0.35]{...}` (mặc định `0.2584`) |

## Giấy phép

[CC BY-NC 4.0](../LICENSE): miễn phí khi dùng cho CV của bạn. Dùng cho mục đích thương mại cần [xin phép](mailto:phunganpp@gmail.com) trước.
