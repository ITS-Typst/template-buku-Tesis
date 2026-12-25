// ============================================================
// WAJIB EDIT — Abstrak bahasa Indonesia dan Inggris (maksimum 350 kata + kata kunci)
// ============================================================

#import "../template/lib.typ": *

// ABSTRAK BAHASA INDONESIA — EDIT DI SINI
// Maksimum 350 kata, tanpa sitasi, tanpa singkatan yg belum didefinisikan.
#let id = [
  Ketidaksiapan karir talenta digital, khususnya mahasiswa tingkat akhir dan _fresh graduate_, masih menjadi salah satu tantangan yang berkontribusi terhadap tingginya angka pengangguran terdidik di Indonesia. Permasalahan ini juga relevan dengan upaya pencapaian _Sustainable Development Goals_ (SDGs) ke-8 serta visi Asta Cita poin 3 dan 4 yang menekankan peningkatan kualitas sumber daya manusia. Permasalahan ini muncul akibat tersebarnya sumber informasi persiapan karir, mulai dari eksplorasi jalur karir, penyusunan dokumen lamaran, hingga persiapan wawancara, yang belum terintegrasi dalam satu platform yang solutif.

  // Lanjutkan abstrak Bahasa Indonesia di sini...
]

// KATA KUNCI BAHASA INDONESIA — EDIT DI SINI
// 3–5 kata kunci, ditulis urut abjad. Tiap elemen bisa pakai markup, misal: [_Design Thinking_], [Kata Biasa]
#let kata-kunci-id = ([Antarmuka Pengguna], [_Design Thinking_], [Pengalaman Pengguna], [Persiapan Karir Digital], [_Usability Testing_])

// ABSTRACT IN ENGLISH — EDIT HERE
// Maximum 350 words.
#let en = [
  The lack of career readiness among digital talents, particularly final-year university students and fresh graduates, remains one of the challenges contributing to the high rate of educated unemployment in Indonesia. This issue is also aligned with the achievement of Sustainable Development Goal (SDG) 8 and Indonesia's Asta Cita agenda, specifically points 3 and 4, which emphasize the development of high-quality human resources. The problem arises from the fragmentation of career preparation resources, ranging from career exploration and application document preparation to interview readiness, which are not yet integrated into a single comprehensive platform.

  // Continue abstract in English here...
]

// KEYWORDS IN ENGLISH — EDIT HERE
// 3–5 keywords, in alphabetical order.
#let kata-kunci-en = ([Career Readiness], [Design Thinking], [Digital Career Preparation], [User Experience], [User Interface])

// ============================================================
// Layout — tidak perlu diedit
// Urutan sesuai standar Tesis: judul abstrak → data mahasiswa → ABSTRAK → isi → kata kunci
// ============================================================

#let _render(data, lang, body, kw) = {
  let judul-hal = if lang == "id" { "ABSTRAK" } else { "ABSTRACT" }
  let judul-abs = if lang == "id" { data.judul.id } else { data.judul.en }
  let kw-label = if lang == "id" { "Kata Kunci" } else { "Keywords" }
  let lbl-nama = if lang == "id" { "Nama" } else { "Name" }
  let lbl-nrp = if lang == "id" { "NRP" } else { "Student Identity Number" }
  let lbl-pemb = if lang == "id" { "Pembimbing" } else { "Supervisor" }
  let pembimbing = (data.pembimbing, ..data.pembimbing-2)

  // Heading tersembunyi: hanya untuk entri Daftar Isi (teks "ABSTRAK" tampil di bawah data mahasiswa)
  headz(hidden: true)[#judul-hal]

  set par(first-line-indent: 0pt)
  align(center)[#set par(justify: false); #text(size: 14pt, weight: "bold")[#upper(judul-abs)]]
  v(0.8cm)

  entry-fields((
    ([#lbl-nama], [#data.mahasiswa.nama]),
    ([#lbl-nrp], [#data.mahasiswa.nrp]),
    ..pembimbing.enumerate().map(((i, p)) => (
      [#lbl-pemb #if pembimbing.len() > 1 [#(i + 1)]], [#p.nama],
    )),
  ), col-widths: (if lang == "id" { 2.8cm } else { 5cm }, 0.5cm, 1fr), row-gutter: 6pt)

  v(1cm)
  align(center, text(size: 14pt, weight: "bold")[#judul-hal])
  v(0.3cm)

  set par(first-line-indent: (amount: 1.5cm, all: true))
  body
  v(0.5cm)
  set par(first-line-indent: 0pt)
  [*#kw-label:* #kw.join([, ])]
}

// Dipanggil per bahasa dari main.typ; halaman kosong disisipkan otomatis
#let halaman-abstrak(data, lang: "id") = {
  if lang == "id" { _render(data, "id", id, kata-kunci-id) }
  else { _render(data, "en", en, kata-kunci-en) }
}
