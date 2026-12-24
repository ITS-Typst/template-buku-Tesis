// ============================================================
// AUTO — Pernyataan orisinalitas Tesis, data dari data.yaml
// ============================================================

#import "../template/lib.typ": *

#let pernyataan-orisinalitas(data) = {
  let inst = data.institusi

  headz[PERNYATAAN ORISINALITAS]
  v(0.8cm)

  // Spasi rapat (±1,15) agar seluruh pernyataan + tanda tangan muat satu halaman
  set par(first-line-indent: 0pt, leading: 0.55em, spacing: 0.55em)

  [Yang bertanda tangan di bawah ini,]
  v(0.3cm)

  set par(justify: false)
  entry-fields((
    ([Nama Mahasiswa (NRP)], [#data.mahasiswa.nama (#data.mahasiswa.nrp)]),
    ([Dosen Pembimbing 1 (NIP)], [#data.pembimbing.nama (#data.pembimbing.nip)]),
    ..data.pembimbing-2.enumerate().map(((i, p)) => (
      [Dosen Pembimbing #(i + 2) (NIP)], [#p.nama (#p.nip)],
    )),
    ([Program Studi], [#inst.prodi]),
    ([Departemen], [#inst.departemen]),
    ([Fakultas], [#inst.fakultas]),
  ), col-widths: (5.1cm, 0.5cm, 1fr), row-gutter: 0.3cm)

  v(0.5cm)

  set par(justify: true)
  [Dengan ini menyatakan bahwa Tesis yang berjudul "*#data.judul.id*" adalah hasil karya sendiri, bersifat orisinal, dan ditulis dengan mengikuti kaidah penulisan ilmiah.]
  v(0.3cm)

  [Apabila di kemudian hari ditemukan ketidaksesuaian dengan pernyataan ini, maka saya bersedia menerima sanksi sesuai dengan ketentuan yang berlaku di #inst.nama.]
  v(0.8cm)

  // Tanda tangan mahasiswa (ruang kosong untuk tanda tangan bermaterai)
  align(right, box(width: 6.4cm, align(left)[
    #inst.kota, #data.tanggal #data.bulan #data.tahun \
    Mahasiswa,
    #v(2.2cm)
    #data.mahasiswa.nama \
    NRP. #data.mahasiswa.nrp
  ]))
  v(0.5cm)

  align(center)[Mengetahui,]
  v(0.1cm)

  // Tanda tangan dosen pembimbing
  set par(justify: false)
  let pembimbing = (data.pembimbing, ..data.pembimbing-2)
  grid(
    columns: pembimbing.len() * (1fr,),
    gutter: 0.5cm,
    ..pembimbing.enumerate().map(((i, p)) => align(center)[
      Dosen Pembimbing #(i + 1),
      #v(2.2cm)
      #p.nama \
      NIP. #p.nip
    ]),
  )
}

// Halaman kosong setelahnya disisipkan otomatis (bagian berikutnya mulai di halaman ganjil)
