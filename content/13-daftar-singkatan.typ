// ============================================================
// OPSIONAL EDIT — Daftar singkatan, tambah/hapus baris sesuai kebutuhan
// Format "Singkatan : Kepanjangan", diurutkan alfabetis. Hapus bagian ini
// (dan pemanggilannya di main.typ) bila tidak ada singkatan.
// ============================================================

#import "../template/lib.typ": headz, entry-fields

#headz[DAFTAR SINGKATAN]
#v(1cm)
#set text(size: 12pt)
#set par(first-line-indent: 0pt)
#entry-fields((
  ([FHE], [Fully Homomorphic Encryption]),
  ([ITS], [Institut Teknologi Sepuluh Nopember]),
  // Tambahkan singkatan lain di sini (urut alfabetis)...
), col-widths: (3cm, 0.5cm, 1fr), row-gutter: 0.8em)
