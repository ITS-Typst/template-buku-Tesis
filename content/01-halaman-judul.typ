// ============================================================
// AUTO — Halaman judul dalam (putih), data dari data.yaml
// Isi sama dengan sampul luar tanpa latar warna fakultas;
// lambang ITS berwarna + garis biru. Bernomor halaman i.
// ============================================================

#import "../template/lib.typ": *
#import "00-cover.typ": isi-sampul, its-blue

#let halaman-judul(data) = {
  set page(
    paper: "a4",
    // margin bawah dipertahankan agar nomor halaman (i) tetap tampil
    margin: (x: 0cm, top: 0cm, bottom: 3cm),
    fill: white,
    header: none,
  )

  // Halaman judul = halaman i (penomoran romawi dimulai di sini)
  counter(page).update(1)

  // Masuk Daftar Isi sebagai "HALAMAN JUDUL" (tidak dirender)
  headz(hidden: true)[HALAMAN JUDUL]

  // Lambang ITS + garis biru horizontal
  place(top + left, dx: 3cm, dy: 3.5cm, image("../assets/brand/Lambang-ITS-1.png", width: 3.5cm))
  place(top, dy: 7.58cm, rect(width: 100%, height: 0.8cm, fill: its-blue))

  place(top + left, dx: 3.2cm, dy: 10.95cm, isi-sampul(data))
}

// Halaman kosong (ii) dipasang eksplisit di main.typ setelah pemanggilan ini
