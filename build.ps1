# Build main.pdf and refresh preview.png (Windows / PowerShell).
# Easiest: double-click build.cmd (it runs this script for you).
# Vietnamese version: "build.cmd vi" or "build.ps1 vi".

param([ValidateSet('en', 'vi')][string]$Lang = 'en')

$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
if ($Lang -eq 'vi') { Set-Location vietnamese }

if (-not (Get-Command pdflatex -ErrorAction SilentlyContinue)) {
    Write-Host 'pdflatex was not found, so LaTeX is not installed (or not on PATH yet).' -ForegroundColor Red
    Write-Host 'Install MiKTeX from https://miktex.org/download, then open a NEW terminal and run this again.'
    Write-Host 'No install wanted? Use Overleaf instead (see README).'
    exit 1
}

Write-Host 'Compiling main.tex... (first run may take a while: MiKTeX downloads missing packages)'
pdflatex -interaction=nonstopmode -halt-on-error main.tex | Out-Null
if ($LASTEXITCODE -ne 0) {
    Write-Host 'LaTeX error. Last lines of main.log:' -ForegroundColor Red
    Get-Content main.log -Tail 25
    exit 1
}

if (Get-Command pdftoppm -ErrorAction SilentlyContinue) {
    Write-Host 'Updating preview.png...'
    pdftoppm -png -r 150 -singlefile main.pdf preview
    Write-Host 'Done: main.pdf and preview.png' -ForegroundColor Green
} else {
    Write-Warning 'pdftoppm not found, preview.png was not updated (it comes with MiKTeX or Poppler).'
    Write-Host 'Done: main.pdf' -ForegroundColor Green
}

