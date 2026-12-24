// ============================================================
// OPSIONAL EDIT — Daftar simbol, tambah/hapus baris sesuai kebutuhan
// Format "Simbol : Keterangan", diurutkan alfabetis. Hapus bagian ini
// (dan pemanggilannya di main.typ) bila tidak ada simbol.
// ============================================================

#import "../template/lib.typ": headz, entry-fields

#headz[DAFTAR SIMBOL]
#v(1cm)
#set text(size: 12pt)
#set par(first-line-indent: 0pt)
#entry-fields((
  ([$d$], [Dimensi vektor]),
  ([$n$], [Jumlah data]),
  // Tambahkan simbol lain di sini (urut alfabetis)...
), col-widths: (3cm, 0.5cm, 1fr), row-gutter: 0.8em)
