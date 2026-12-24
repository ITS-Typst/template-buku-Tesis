// ============================================================
// AUTO — Heading tanpa nomor untuk DAFTAR ISI, DAFTAR PUSTAKA, dll
//
// hidden: true → heading TIDAK ditampilkan, tetapi tetap masuk Daftar Isi
// (dipakai untuk Halaman Judul dan judul "ABSTRAK"/"ABSTRACT" yang tampil
// di bawah judul abstrak sesuai standar Tesis).
// ============================================================

#let headz(outlined: true, size: auto, hidden: false, body) = {
  let h = heading(
    level: 1,
    outlined: outlined,
    numbering: none,
    // Membungkus body dengan text(size) agar tidak di-override show rule di template.typ
    if size != auto { text(size: size, body) } else { body },
  )
  if hidden [#h <heading-tersembunyi>] else { h }
}
