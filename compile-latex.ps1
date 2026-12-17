# Script Kompilasi Dokumen LaTeX Jurnal Ilmiah Proyek 2 (format JEISBI)
# Jalankan di terminal PowerShell: .\compile-latex.ps1

$DocName = "main"
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "  Mengkompilasi Jurnal Proyek 2 (LaTeX)... " -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan

# Dua kali agar nomor gambar, tabel, persamaan, dan rujukan terisi
pdflatex -interaction=nonstopmode $DocName.tex
pdflatex -interaction=nonstopmode $DocName.tex

if (Test-Path "$DocName.pdf") {
    Copy-Item "$DocName.pdf" "Jurnal-Proyek2-Coneckin.pdf" -Force
    Write-Host "[OK] Berhasil menghasilkan Jurnal-Proyek2-Coneckin.pdf" -ForegroundColor Green
} else {
    Write-Host "[FAIL] Gagal menghasilkan PDF. Periksa $DocName.log" -ForegroundColor Red
}
