// ============================================================
// AUTO — Daftar algoritma, dibangun otomatis dari #kode-semu()
// Alternatif penamaan dari content/11-daftar-kode-semu.typ (isi & sumber
// sama persis, cuma judul halaman beda). Pakai yang mana saja sesuai
// istilah yang diminta pembimbing/institusi — ganti include-nya di
// main.typ, jangan sertakan keduanya sekaligus (figure sumbernya sama).
// ============================================================

#import "../template/lib.typ": headz
#headz[DAFTAR ALGORITMA]
#v(1cm)
#show outline.entry: it => {
  set text(size: 12pt, weight: "regular")
  set par(hanging-indent: 7em)
  v(0.6em, weak: true)
  it
}
#outline(title: none, target: figure.where(kind: "kode-semu"))
