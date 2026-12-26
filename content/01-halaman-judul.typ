// ============================================================
// AUTO — Halaman judul dalam (putih), data dari data.yaml
// Isi sama dengan sampul luar tanpa latar warna fakultas;
// lambang ITS berwarna + garis biru. Tidak bernomor halaman
// (penomoran romawi dimulai dari lembar pengesahan, lihat main.typ).
// ============================================================

#import "../template/lib.typ": *
#import "00-cover.typ": isi-sampul, its-blue

#let halaman-judul(data) = {
  set page(
    paper: "a4",
    margin: (x: 0cm, top: 0cm, bottom: 3cm),
    fill: white,
    header: none,
  )

  // Masuk Daftar Isi sebagai "HALAMAN JUDUL" (tidak dirender)
  headz(hidden: true)[HALAMAN JUDUL]

  // Lambang ITS + garis biru horizontal — sama dengan sampul luar (Lampiran 8A-8C):
  // 20 mm dari atas, 40 mm dari kiri, tinggi logo 35 mm, celah 15 mm sebelum garis biru (di 7cm)
  place(top + left, dx: 4cm, dy: 2cm, image("../assets/brand/Lambang-ITS-1.png", width: 3.5cm))
  place(top, dy: 7cm, rect(width: 100%, height: 0.8cm, fill: its-blue))

  place(top + left, dx: 4cm, dy: 10.95cm, isi-sampul(data))
}

// Halaman kosong (tanpa nomor) dipasang eksplisit di main.typ setelah pemanggilan ini
