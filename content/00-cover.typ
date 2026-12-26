// ============================================================
// AUTO — Halaman sampul luar Tesis (latar warna fakultas), data dari data.yaml
// Tata letak: area putih + logo → garis biru ITS → celah putih → area warna fakultas
// (FTEIC = kuning #FFD700, atur di data.yaml: warna-sampul).
// ============================================================

#import "../template/lib.typ": *

#let its-blue = rgb(0, 103, 172)

// Blok identitas (kode Tesis, judul, mahasiswa, pembimbing, program studi).
// Dipakai bersama oleh sampul luar dan halaman judul dalam (01-halaman-judul.typ).
#let isi-sampul(data) = {
  let inst = data.institusi
  set text(font: "Trebuchet MS", size: 12pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.45em, spacing: 0.45em)

  block(width: 15cm)[
    // Kode Tesis — bold sesuai pedoman (hanya baris ini & judul yang bold)
    #text(weight: "bold")[Tesis-Sidang Akhir - #data.kode-mk]
    #v(0.45cm)

    // Judul — Capitalize Each Word sesuai EYD
    // Tinggi tetap agar blok di bawahnya tidak bergeser oleh panjang judul (maks. ±6 baris)
    #block(height: 4.7cm, text(size: 18pt, weight: "bold")[#data.judul.id])

    // Mahasiswa
    #upper(data.mahasiswa.nama) \
    #data.mahasiswa.nrp
    #v(1.3cm)

    // Dosen pembimbing (1 atau 2 orang) — hanya nama, tanpa NIP
    // (NIP hanya ditulis di Lembar Pengesahan, sesuai contoh pedoman Lampiran 6B/6C).
    DOSEN PEMBIMBING \
    #(data.pembimbing, ..data.pembimbing-2).map(p => p.nama).join([ \ ])
    #v(1.3cm)

    // Program, bidang keahlian, dan institusi
    PROGRAM MAGISTER \
    BIDANG KEAHLIAN #upper(inst.bidang-keahlian) \
    PROGRAM STUDI #upper(inst.prodi) \
    #upper(inst.departemen) \
    #upper(inst.fakultas) \
    #upper(inst.nama) \
    #upper(inst.kota) \
    #data.tahun
  ]
}

#let halaman-cover(data) = {
  set page(
    paper: "a4",
    margin: 0cm,
    fill: white,
    header: none,
    footer: none,
    numbering: none,
    background: {
      // Garis biru ITS — 2cm (atas ke logo) + 3,5cm (tinggi logo) + 1,5cm (celah) = 7cm
      place(top, dy: 7cm, rect(width: 100%, height: 0.8cm, fill: its-blue))
      // Area warna fakultas (celah putih 0,26 cm di atasnya)
      place(top, dy: 8.06cm, rect(width: 100%, height: 100% - 8.06cm, fill: rgb(data.warna-sampul)))
    },
  )

  // Lambang ITS di area putih — 20 mm dari atas, 40 mm dari kiri, tinggi 35 mm (Lampiran 6A/6C)
  place(top + left, dx: 4cm, dy: 2cm, image("../assets/brand/Lambang-ITS-1.png", width: 3.5cm))

  place(top + left, dx: 4cm, dy: 11.1cm, isi-sampul(data))
}
