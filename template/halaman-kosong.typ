// ============================================================
// AUTO — Halaman kosong antar bagian (cetak bolak-balik)
//
// Standar Tesis: setiap bagian/bab baru dimulai di halaman ganjil.
// Untuk bagian yang diawali heading (headz / = BAB), show rule heading
// di template.typ memakai pagebreak(to: "even") (halaman fisik genap =
// halaman bernomor ganjil, karena sampul tidak dinomori): bila halaman berikutnya
// bernomor genap, Typst menyisipkan halaman kosong OTOMATIS — tidak perlu dipanggil
// manual. Teks "[Halaman ini sengaja dikosongkan]" pada halaman sisipan itu
// digambar oleh `latar-halaman-kosong` (dipasang sebagai page foreground).
//
// halaman-kosong() hanya dipakai untuk halaman tanpa heading
// (mis. setelah Halaman Judul) dan sebagai penutup dokumen.
// ============================================================

#let _teks-kosong(lang) = text(style: "italic")[#if lang == "id" [\[Halaman ini sengaja dikosongkan\]] else [\[This page is intentionally left blank\]]]

// Penanda posisi sebelum & sesudah pagebreak(to: "even") — dipasang di show rule heading.
// ekstra: true → penanda tambahan di akhir konten yang diikuti perubahan gaya halaman
// (mis. `set page` di lembar pengesahan atau pergantian penomoran di main.typ), karena
// perubahan gaya itu sendiri sudah memulai halaman baru sebelum heading berikutnya.
#let tandai-akhir-bagian(ekstra: false) = if ekstra [#metadata(none)<kosong-ekstra>] else [#metadata(none)<kosong-akhir>]
#let tandai-awal-bagian() = [#metadata(none)<kosong-awal>]

// Page foreground: gambar teks pada halaman yang terlewati oleh pagebreak(to: "even")
#let latar-halaman-kosong = context {
  let n = here().page()
  let akhir = query(<kosong-akhir>).map(m => m.location().page())
  let awal = query(<kosong-awal>).map(m => m.location().page())
  let ekstra = query(<kosong-ekstra>).map(m => m.location().page())
  // Bagian ke-i: penanda akhir di halaman a, awal bagian di halaman h. Halaman antara
  // konten terakhir dan h adalah halaman sisipan (kosong). Konten terakhir = penanda
  // ekstra terdekat sebelum a (bila ada, setelah awal bagian sebelumnya), selain itu a.
  let kosong = range(calc.min(akhir.len(), awal.len())).any(i => {
    let a = akhir.at(i)
    let awal-sebelum = if i == 0 { 0 } else { awal.at(i - 1) }
    let lo = ekstra.filter(e => e <= a and e >= awal-sebelum).fold(a, calc.min)
    lo < n and n < awal.at(i)
  })
  if kosong { place(top + center, dy: 3.5cm, _teks-kosong("id")) }
}

#let halaman-kosong(lang: "id", trailing: true) = {
  pagebreak()
  align(center, _teks-kosong(lang))
  if trailing { pagebreak() }
}
