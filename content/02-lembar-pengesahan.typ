// ============================================================
// AUTO — Lembar pengesahan Tesis, data dari data.yaml
// Latar ornamen ITS + lambang watermark (assets/brand/*-pengesahan.*).
// ============================================================

#import "../template/lib.typ": *

#let lembar-pengesahan(data) = {
  set page(
    background: {
      place(top + left, image("../assets/brand/background-pengesahan.jpg", width: 100%, height: 100%))
      place(top + left, dx: 3.09cm, dy: 7.69cm, image("../assets/brand/logo-pengesahan.png", width: 14.8cm))
    },
  )

  headz[LEMBAR PENGESAHAN TESIS]
  v(0.5cm)

  set par(first-line-indent: 0pt, leading: 0.6em, spacing: 0.6em)
  set text(weight: "bold")

  align(center)[
    #set par(justify: false)
    Tesis disusun untuk memenuhi salah satu syarat memperoleh gelar \
    #data.gelar \
    di \
    #data.institusi.nama
    #v(0.7cm)

    Oleh: \
    #data.mahasiswa.nama \
    NRP. #data.mahasiswa.nrp
    #v(0.7cm)

    Tanggal Ujian: #data.tanggal-ujian \
    Periode Wisuda: #data.periode-wisuda
    #v(0.7cm)

    Disetujui oleh:
  ]
  v(0.4cm)

  // Pembimbing 1, Pembimbing 2 (jika ada), lalu para penguji — dinomori berurutan
  let semua = (
    (data.pembimbing, "Pembimbing 1"),
    ..data.pembimbing-2.enumerate().map(((i, p)) => (p, "Pembimbing " + str(i + 2))),
    ..data.penguji.map(p => (p, p.label)),
  )

  for (i, (orang, peran)) in semua.enumerate() {
    grid(
      columns: (0.8cm, 1fr),
      [#(i + 1).],
      [
        #orang.nama \
        NIP. #orang.nip \
        (#peran) #h(1fr) #box(width: 3.3cm, repeat[.])
      ],
    )
    v(0.45cm)
  }

  v(0.2cm)
  [Kepala #data.institusi.departemen]
  v(1.6cm)
  [#underline(data.kepala-departemen.nama) \
  NIP. #data.kepala-departemen.nip]

  // Penanda akhir bagian (set page di atas membuat batas halaman sebelum heading berikutnya)
  tandai-akhir-bagian(ekstra: true)
}
