# Harvard resume template (LaTeX)

The English template is `main.tex` in the root. `vietnamese/` is an add-on with
its own `main.tex`, `README.md` and `preview.png`. Both use pdfLaTeX.

| | English | Vietnamese |
|---|---|---|
| Paper | Letter | A4 |
| Build | `sh build.sh` | `sh build.sh vi` |
| Font | Carlito 11bp (Calibri widths) | TeX Gyre Heros 10bp (like Arial, has T5) |

On Windows: `powershell -ExecutionPolicy Bypass -File build.ps1 [vi]`. Do not run
the `.cmd` files from a tool: they wait for Enter.

## Rules

- Each `main.tex` must stay a single file, because its Overleaf link opens only that file.
- The reference is the Word template (Accessible-MCS-Resume-Template-Bullet-Points.docx,
  git-ignored). Export a copy to PDF with Word and compare positions. The
  English file is within about 0.4pt vertically and 0.3pt horizontally (0.84pt in
  the first Experience entry). The Vietnamese file keeps the same line positions
  within about 1pt, but its font differs. Do not round or tidy the spacing values.
- English only: Word uses no kerning, no ligatures and equally wide digits. Do not add
  microtype or remove `\nokerning`. `--`, `---` and LaTeX quotes must keep working.
- Line positions must not depend on the letters: keep `\linetop` and `\aftertable`.
- The layout code from `\pagestyle` to `\begin{document}` is duplicated on
  purpose. Make every layout change in both files. Intended differences: font size,
  `\indenteditem` is only in the English file, and `\note` is translated.
- Keep both sample resumes to one page, with selectable text.
- Never invent resume facts (employers, dates, numbers). Ask, or leave a placeholder.
- Do not commit PDFs or `.docx` files. Commit the preview when the output changes.

## Check a change

1. Build each version you touched.
2. The log has no `Overfull`, `Missing character` or `!` lines, and says `1 page`.
3. Look at the preview image. For Vietnamese, also check the accents.

To save tokens, read only the part after `\begin{document}` for content edits,
and search logs instead of reading them whole.
