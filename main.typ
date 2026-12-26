// ============================================================
// AUTO — Entry point utama, orchestrator dokumen Tesis. Jangan diubah.
// ============================================================

#import "template/lib.typ": *
#import "template/template.typ": template
#import "content/00-cover.typ": halaman-cover
#import "content/01-halaman-judul.typ": halaman-judul
#import "content/02-lembar-pengesahan.typ": lembar-pengesahan
#import "content/03-pernyataan-orisinalitas.typ": pernyataan-orisinalitas
#import "content/04-pernyataan-ai.typ": pernyataan-ai
#import "content/05-abstrak.typ": halaman-abstrak
#import "content/06-kata-pengantar.typ": kata-pengantar
#import "content/17-biodata-penulis.typ": biodata-penulis

// Load metadata dari data.yaml
#let data = yaml("data.yaml")

// Document metadata
#set document(
  title: data.judul.id,
  author: data.mahasiswa.nama,
)

// Wrap semua konten dalam template
#show: template

// Catatan cetak bolak-balik: setiap bagian/bab yang diawali heading otomatis
// dimulai di halaman ganjil; halaman kosong disisipkan oleh template bila perlu.

// ============================================================
// SAMPUL LUAR (tanpa nomor halaman)
// ============================================================
#set page(numbering: none)
#halaman-cover(data)

// ============================================================
// FRONT MATTER — penomoran romawi, mulai i dari Lembar Pengesahan
// (Pedoman Tesis DirAkad, hlm. 4 poin 9 & hlm. 12 poin 2a: halaman judul
// tidak diberi nomor halaman; penomoran romawi dimulai dari lembar pengesahan)
// ============================================================
#set page(numbering: none)

// Halaman Judul (tanpa nomor halaman) + halaman kosong (tanpa nomor halaman)
#halaman-judul(data)
#halaman-kosong(lang: "id")

// Lembar Pengesahan — mulai penomoran romawi di sini (i)
#set page(numbering: "i")
#counter(page).update(1)
#lembar-pengesahan(data)

// Pernyataan Orisinalitas
#pernyataan-orisinalitas(data)

// Pernyataan Kode Etik Penggunaan AI Generatif (opsional — data.yaml: pernyataan-ai)
#if data.at("pernyataan-ai", default: false) { pernyataan-ai(data) }

// Kata Pengantar
#kata-pengantar(data)

// Abstrak
#halaman-abstrak(data, lang: "id")
#halaman-abstrak(data, lang: "en")

// Daftar Isi
#include "content/07-daftar-isi.typ"

// Daftar Gambar (Pedoman Tesis DirAkad, hlm. 31: gambar sebelum tabel)
#include "content/08-daftar-gambar.typ"

// Daftar Tabel
#include "content/09-daftar-tabel.typ"

// Daftar Algoritma (dibangun dari figure #kode-semu(), lihat template/algoritma.typ)
// Alternatif: content/11-daftar-kode-semu.typ (isi sama, judul halaman "DAFTAR KODE
// SEMU") — ganti include di bawah ini bila institusi/pembimbing memakai istilah itu.
#include "content/10-daftar-algoritma.typ"

// Daftar Kode Program (kode sumber)
#include "content/12-daftar-kode-sumber.typ"

// Daftar Singkatan (opsional)
#include "content/13-daftar-singkatan.typ"

// Daftar Simbol / Notasi (opsional — "Daftar notasi/simbol" pada pedoman)
#include "content/14-daftar-simbol.typ"

// ============================================================
// MAIN MATTER — penomoran arab
// ============================================================

// Front matter diakhiri di halaman bernomor genap (halaman kosong bila perlu),
// agar BAB 1 jatuh di halaman ganjil.
#tandai-akhir-bagian(ekstra: true)
#pagebreak(weak: true, to: "even")
#set page(numbering: "1")
#counter(page).update(1)
#counter(heading).update(0)

// Bab-bab — edit di content/chapters/01-bab1.typ dst.
#include "content/chapters/01-bab1.typ"
#include "content/chapters/02-bab2.typ"
#include "content/chapters/03-bab3.typ"
#include "content/chapters/04-bab4.typ"
#include "content/chapters/05-bab5.typ"

// #include "content/chapters/06-bab6.typ"

// Daftar Pustaka
#include "content/15-daftar-pustaka.typ"

// Lampiran
#include "content/16-lampiran.typ"

// Biografi Penulis — bagian terakhir, diikuti halaman kosong penutup (tanpa trailing break)
#biodata-penulis(data)
#halaman-kosong(lang: "id", trailing: false)
