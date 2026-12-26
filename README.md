![Hero](assets/brand/readme-hero.webp)

<div align="center">
  <h1>Template Buku Tesis</h1>

  <p>
    <img src="https://img.shields.io/badge/license-MIT-blue" alt="License MIT">
    <img src="https://img.shields.io/badge/built%20with-Typst-239dad" alt="Built with Typst">
    <img src="https://img.shields.io/badge/typst-%E2%89%A50.13-blueviolet" alt="Typst ≥ 0.13">
    <img src="https://img.shields.io/badge/abstrak-ID%20%2F%20EN-green" alt="Abstrak ID / EN">
    <img src="https://img.shields.io/badge/institusi-ITS-0067AB" alt="ITS">
  </p>

  <p>Template <a href="https://typst.app">Typst</a> untuk penulisan Buku Tesis Program Magister Institut Teknologi Sepuluh Nopember (ITS).</p>
</div>

## Prasyarat

- **Typst** ≥ 0.13 - [typst.app/docs](https://typst.app/docs) atau instal via:
  ```bash
  # Windows
  winget install --id Typst.Typst

  # macOS / Linux
  brew install typst
  ```
- **Font**: Times New Roman (isi) dan Trebuchet MS (sampul & halaman judul). Bila tidak terpasang, Typst memakai font cadangan dan menampilkan peringatan.
- **VSCode** (opsional) - instal ekstensi [Tinymist Typst](https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist) untuk preview real-time.

## Struktur Proyek

```
.
├── main.typ                    # Entry point
├── data.yaml                   # Isi data kamu di sini
├── template/                   # Engine template
│   ├── template.typ
│   ├── lib.typ
│   └── helpers/, gambar/, ...
├── content/
│   ├── 05-abstrak.typ          # Tulis abstrak
│   ├── 06-kata-pengantar.typ   # Tulis kata pengantar
│   ├── chapters/
│   │   ├── 01-bab1.typ         # Tulis isi bab
│   │   ├── 02-bab2.typ
│   │   └── ...
│   └── ...
├── assets/
│   ├── brand/                  # Lambang ITS, latar lembar pengesahan
│   └── figures/                # Taruh gambar di sini
└── references/                 # Template-Tesis.pdf (acuan) + dokumen pedoman
```

## Standar Format Tesis

| Item | Spesifikasi |
|---|---|
| Kertas | A4 (210 × 297 mm), cetak bolak-balik |
| Font isi | Times New Roman 12 pt |
| Spasi | 1,5 |
| Indentasi paragraf | 1 cm (paragraf pertama setelah judul juga menjorok), tanpa jarak antarparagraf |
| Margin (halaman bernomor ganjil) | Atas 3,5 · Bawah 3 · Kiri 4 · Kanan 3 cm |
| Margin (halaman bernomor genap) | Atas 3,5 · Bawah 3 · Kiri 3 · Kanan 4 cm |
| Nomor halaman | Tengah bawah; romawi kecil (i, ii, …) untuk halaman depan, arab (1, 2, …) mulai BAB 1 |
| Judul bab | `BAB n` + judul, huruf kapital, tebal 14 pt, rata tengah; selalu mulai di halaman ganjil |
| Judul subbab | Tebal 12 pt, penomoran `1.1.`, `1.1.1.` |
| Daftar isi | Sampai 3 level |
| Sitasi & pustaka | Sistem nama–tahun (APA/Harvard), mis. (Neuman, 1980); lebih dari dua penulis → *dkk* |
| Judul / abstrak | Judul maks. 20 kata · abstrak maks. 350 kata · 3–5 kata kunci urut abjad |
| Sampul | Area putih + lambang → garis biru ITS → area warna fakultas (FTEIC: kuning `#FFD700`) |

Halaman kosong untuk cetak bolak-balik disisipkan **otomatis** oleh template (bertuliskan *[Halaman ini sengaja dikosongkan]*), sehingga setiap bab/bagian selalu mulai di halaman ganjil.

## Urutan Halaman

| Bagian | Penomoran |
|---|---|
| Sampul luar | — |
| Halaman Judul | i |
| Lembar Pengesahan Tesis, Pernyataan Orisinalitas, Kata Pengantar | Romawi kecil |
| Abstrak (ID), Abstract (EN) | Romawi kecil |
| Daftar Isi, Daftar Tabel, Daftar Gambar, Daftar Simbol, Daftar Singkatan, Daftar Algoritma, Daftar Kode Program | Romawi kecil |
| BAB 1 Pendahuluan · BAB 2 Kajian Pustaka · BAB 3 Metodologi Penelitian · BAB 4 Hasil dan Pembahasan · BAB 5 Kesimpulan dan Saran | Arab (1, 2, 3…) |
| Daftar Pustaka, Lampiran, Biografi Penulis | Menyambung arab |

> Halaman depan (sampul, judul, pengesahan, pernyataan) memakai satu bahasa (Indonesia). Hanya abstrak yang dua bahasa. *Pernyataan Kode Etik Penggunaan AI Generatif* bersifat opsional: set `pernyataan-ai: true` di `data.yaml` untuk menyertakannya.

Subbab BAB 1 sesuai standar: Latar Belakang, Rumusan Masalah, Tujuan Penelitian, Manfaat Penelitian, Kontribusi Penelitian, Batasan Masalah. Tiap bab diawali paragraf pengantar yang menyebut seluruh subbabnya.

## Cara Pakai

### 1. Isi Metadata (`data.yaml`)

Edit `data.yaml` dengan data tesis kamu:

```yaml
kode-mk: "EF235401"

judul:
  id: "Judul Tesis dalam Bahasa Indonesia"
  en: "Thesis Title in English"

mahasiswa:
  nama: "Nama Lengkap"
  nrp: "6025XXXXXX"

pembimbing:                       # Dosen Pembimbing 1
  nama: "Nama Dosen, Gelar"
  nip: "XXXXXXXX XXXXXX X XXX"

pembimbing-2:                     # Dosen Pembimbing 2 (boleh [])
  - nama: "Nama Dosen, Gelar"
    nip: "XXXXXXXX XXXXXX X XXX"

penguji:
  - nama: "Nama Penguji, Gelar"
    nip: "XXXXXXXX XXXXXX X XXX"
    label: "Penguji 1"

kepala-departemen:
  nama: "Nama Kepala Departemen, Gelar"
  nip: "XXXXXXXX XXXXXX X XXX"

institusi:
  bidang-keahlian: "Manajemen Cerdas Informasi"   # sesuai RMK
  prodi: "S2 Teknik Informatika"
  departemen: "Departemen Teknik Informatika"
  fakultas: "Fakultas Teknologi Elektro dan Informatika Cerdas"
  nama: "Institut Teknologi Sepuluh Nopember"
  kota: "Surabaya"

gelar: "Magister Komputer (M.Kom.)"
warna-sampul: "#FFD700"           # warna fakultas (FTEIC = kuning)

tanggal-ujian: "dd Bulan yyyy"
periode-wisuda: "Bulan yyyy"

tahun: "2026"
bulan: "Juli"
tanggal: "22"

pernyataan-ai: false              # true = sertakan pernyataan etika AI
```

> Field `pembimbing-2` boleh array kosong `[]` bila hanya ada satu pembimbing; seluruh halaman (sampul, pengesahan, pernyataan, abstrak, kata pengantar) menyesuaikan otomatis. Tambah/hapus entri `penguji` sesuai jumlah penguji.

Warna sampul per fakultas: FSAD `#0F8140` · FTIRS `#B31E23` · FTEIC `#FFD700` · FTSPK `#231F20` · FTK `#26AEE4` · FDKBD `#4B0082`.

### 2. Tulis Konten

| Yang diubah | File |
|---|---|
| Abstrak (ID + EN) | `content/05-abstrak.typ` |
| Kata Pengantar | `content/06-kata-pengantar.typ` |
| Bab 1–5 | `content/chapters/01-bab1.typ` s.d. `05-bab5.typ` |
| Daftar Simbol / Singkatan | `content/14-daftar-simbol.typ`, `content/13-daftar-singkatan.typ` |
| Daftar Pustaka | `daftar-pustaka.bib` |
| Lampiran | `content/16-lampiran.typ` |
| Biografi Penulis | `content/17-biodata-penulis.typ` |
| Gambar | `assets/figures/` |

Lembar pengesahan: tanda tangan, NIP, dan nama penguji diisi dari `data.yaml`. Pada lembar pernyataan, ruang kosong di atas nama mahasiswa disediakan untuk tanda tangan bermaterai.

### 3. Compile

```bash
# Compile sekali → main.pdf
typst compile main.typ

# Compile dengan nama file output kustom
typst compile main.typ NamaLengkap-NRP-Tesis.pdf

# Watch mode — auto-compile setiap kali file disimpan (tanpa VSCode)
typst watch main.typ
```

> Jika menggunakan VSCode + ekstensi Tinymist, preview sudah real-time otomatis tanpa perlu menjalankan `watch` secara manual. `watch` berguna jika bekerja di luar VSCode (terminal, editor lain, dsb).

## Helper Functions

Template menyediakan beberapa fungsi pembantu yang sudah di-import otomatis di setiap bab:

| Fungsi | Kegunaan |
|---|---|
| `#gambar(...)` | Sisipkan gambar dengan caption dan label otomatis |
| `#kode-sumber(...)` | Blok **kode program** dengan syntax highlight (masuk Daftar Kode Program) |
| `#kode-semu(...)` | Blok **algoritma** gaya LaTeX `algorithmic`: Require/Ensure, baris bernomor (masuk Daftar Algoritma) |
| `algo-for`, `algo-forall`, `algo-while`, `algo-if` | Blok bersarang di dalam `kode-semu` (otomatis menjorok + `end for` / `end if`) |
| `algo-return`, `algo-fn`, `algo-call` | `return …`, nama prosedur SMALL CAPS, pemanggilan `NAMA(arg)` |
| `#timeline-table(...)` | Tabel jadwal kegiatan (Gantt-style) |
| `#allow-table-break[...]` | Tabel panjang yang bisa terpotong antar halaman |

Contoh algoritma (setiap argumen = satu baris bernomor):

```typst
#kode-semu(
  caption: "Algoritma Deteksi Format Multi-Kriteria",
  require: [File input $f$, _Registry parser_ $P$, _Threshold_ $theta$, $epsilon$],
  ensure: [_Parser_ terpilih $p^*$, Skor pembobotan $S^*$],
  algo-forall($p_i in P$,
    $S[p_i] <- 0.3 dot F_"sig" (f, p_i) + 0.4 dot F_"ns" (f, p_i)$,
  ),
  [$p^* <- arg max_(p in P) S[p]$; #h(1em) $S^* <- S[p^*]$],
  algo-if($S^* < theta$, algo-return(algo-fn("ManualSelection"))),
  algo-if($Delta S < epsilon$, algo-call("TriggerAmbiguityWarning")),
  algo-return[$p^*, S^*$],
) <alg-deteksi>
```

`algo-if` menerima cabang else lewat `lain: (...)`. Di file bab, impor helper yang dipakai, mis. `#import "../../template/lib.typ": kode-semu, algo-forall, algo-if, algo-return, algo-fn, algo-call`.

Penomoran gambar, tabel, algoritma, dan kode program mengikuti bab (mis. *Gambar 2.1*), dan persamaan bernomor di ujung kanan (mis. *(2.1)*). Untuk contoh penggunaan lengkap, lihat langsung implementasinya di file-file bab yang sudah ada (`content/chapters/`).

> Isi contoh pada abstrak, bab, dan daftar pustaka hanyalah ilustrasi pemakaian fitur template — ganti seluruhnya dengan isi tesis kamu.

## Cara Tambah Bab Baru

Standar Tesis terdiri dari BAB 1–5. Bila memang perlu bab tambahan, buat file baru, misal `content/chapters/06-bab6.typ`:

```typst
= JUDUL BAB UPPERCASE

== Sub Bab

Isi konten di sini.
```

Lalu uncomment / tambahkan di `main.typ`:

```typst
#include "content/chapters/06-bab6.typ"
```

## Referensi

Folder `references/` memuat `Template-Tesis.pdf`, contoh tata letak Tesis yang menjadi acuan template ini.

## Lisensi

Dirilis di bawah lisensi **MIT** - lihat [LICENSE](LICENSE) untuk teks lengkapnya. Bebas digunakan, dikembangkan, dan disesuaikan dengan kebutuhan.
