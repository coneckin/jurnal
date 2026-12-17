# Jurnal Ilmiah Proyek 2 - Coneckin

Naskah jurnal Proyek 2 Program Studi Sarjana Terapan Teknik Informatika, Universitas Logistik dan Bisnis Internasional (ULBI), ditulis dengan LaTeX dalam format JEISBI (*Journal of Emerging Information Systems and Business Intelligence*): satu kolom, A4, Times, rujukan bernomor gaya IEEE.

Struktur repositori dan alur rilis mengikuti [Project Instruction](https://ll.my.id/instruction/).

## Judul Artikel
**Coneckin: Otomasi Login Captive Portal WiFi Kampus Pada Android Dengan Kredensial Terenkripsi**

## Struktur Berkas

```
jurnal/
├── .github/workflows/release.yml   # CI/CD: compile LaTeX dan rilis PDF otomatis
├── figures/                        # arsitektur.png (Gambar 1), alur.png (Gambar 2)
├── main.tex                        # Dokumen induk: pengaturan format, judul, penulis, abstrak
├── isi.tex                         # Isi naskah: Pendahuluan sampai Ucapan Terima Kasih
├── referensi.tex                   # Daftar rujukan [1] sampai [19]
├── compile-latex.ps1               # Kompilasi lokal (Windows PowerShell)
└── README.md
```

## Menambah atau Mengubah Rujukan

Rujukan ditulis manual di `referensi.tex` supaya urutan dan bentuknya sama dengan naskah. Kutip di `isi.tex` dengan `\cite{rN}` (contoh `\cite{r8}`), dengan N sesuai nomor di `referensi.tex`.

## Alur Kerja Otomatisasi (CI/CD)

Setiap perubahan pada cabang `main` akan:
1. Menjalankan GitHub Actions workflow `release.yml`.
2. Mengompilasi `main.tex` menjadi PDF dengan TeX Live.
3. Membuat tag rilis `v1.0.<nomor_build>`.
4. Menerbitkan rilis di GitHub Releases dengan melampirkan `Jurnal-Proyek2-Coneckin.pdf`.

## Kompilasi Lokal

```powershell
.\compile-latex.ps1
```
