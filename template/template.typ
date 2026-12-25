// ============================================================
// AUTO — Page setup, tipografi, dan show rules heading. Jangan diubah.
// Standar Tesis Program Magister ITS:
//   A4 · Times New Roman 12pt · spasi 1,5 · indentasi paragraf 1,5 cm (1 tab)
//   Margin bolak-balik: atas 3,5 · bawah 3 · dalam 4 · luar 3 (cm)
//   Nomor halaman di tengah bawah · bab baru di halaman ganjil
// ============================================================

#import "lib.typ": *

#let template(body) = {
  // Page setup
  // `binding: right` karena sampul (halaman fisik 1) tidak ikut penomoran:
  // halaman bernomor ganjil (i, 1, ...) jatuh di halaman fisik genap dan harus
  // memakai margin dalam (4 cm) di kiri.
  set page(
    paper: "a4",
    margin: (inside: 4cm, outside: 3cm, top: 3.5cm, bottom: 3cm),
    binding: right,
    foreground: latar-halaman-kosong,
    footer: context {
      let fmt = here().page-numbering()
      if fmt != none {
        align(center, counter(page).display(fmt))
      }
    },
  )

  // Typography
  set text(
    font: "Times New Roman",
    size: 12pt,
    lang: "id",
    hyphenate: false,
  )

  // Spasi 1,5 (jarak antarbaris ±18 pt, sama dengan \onehalfspacing pada acuan LaTeX)
  // · paragraf menjorok 1 cm (termasuk paragraf pertama setelah heading)
  // · tanpa jarak tambahan antarparagraf (spacing = leading)
  set par(
    justify: true,
    leading: 0.85em,
    spacing: 0.85em,
    first-line-indent: (amount: 1.5cm, all: true),
    linebreaks: "optimized",
  )
  // Elemen berikut bukan paragraf isi → tanpa indentasi
  show heading: set par(first-line-indent: 0pt)
  show figure: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show list: set par(first-line-indent: 0pt)
  show terms: set par(first-line-indent: 0pt)
  show outline.entry: set par(first-line-indent: 0pt)
  show bibliography: set par(first-line-indent: 0pt)
  show footnote.entry: set par(first-line-indent: 0pt)

  // List & enum
  set enum(indent: 0.8cm, body-indent: 0.6em)
  set list(indent: 1.25cm, body-indent: 0.6em)

  // Figure numbering: Gambar 1.1 per bab
  set figure(
    numbering: (..n) => {
      let h = counter(heading).get()
      let bab = if h.len() > 0 { h.at(0) } else { 0 }
      numbering("1.1", bab, n.pos().at(0))
    },
    gap: 0.65em,
  )
  // Caption: label tebal ("Gambar 2.1"), teks biasa 12pt, rata kiri
  set figure.caption(separator: [ ])
  show figure.caption: it => context block(width: 100%, {
    set align(left)
    set par(justify: true, first-line-indent: 0pt)
    text(weight: "bold")[#it.supplement #it.counter.display(it.numbering)]
    it.separator
    it.body
  })
  show figure.where(kind: table): set figure.caption(position: top)
  // Algoritma: gaya LaTeX algorithm (garis atas–caption–garis–isi–garis)
  show figure.where(kind: "kode-semu"): gaya-kode-semu

  // Persamaan bernomor per bab di ujung kanan: (2.1)
  set math.equation(numbering: (..n) => {
    let h = counter(heading).get()
    let bab = if h.len() > 0 { h.at(0) } else { 0 }
    numbering("(1.1)", bab, n.pos().at(0))
  })

  // Table styling
  show table: set text(size: 11pt)
  show table: set par(justify: true, first-line-indent: 0pt)
  set table(stroke: 0.5pt, inset: 6pt)

  // Heading setup + figure counter reset per bab
  set heading(numbering: (..nums) => {
    let n = nums.pos()
    if n.len() == 1 { "BAB " + str(n.first()) }
    else { numbering("1.1.1.", ..n) }
  })

  show heading.where(level: 1): it => {
    // Reset counter gambar/tabel/kode/persamaan setiap bab baru
    counter(figure.where(kind: image)).update(0)
    counter(figure.where(kind: table)).update(0)
    counter(figure.where(kind: "kode")).update(0)
    counter(figure.where(kind: "kode-semu")).update(0)
    counter(math.equation).update(0)

    // Bab/bagian baru wajib mulai di halaman BERNOMOR ganjil (cetak bolak-balik):
    // bila halaman berikutnya bernomor genap, Typst menyisipkan halaman kosong otomatis.
    // `to: "even"` karena pagebreak(to:) menghitung halaman FISIK, dan sampul (halaman
    // fisik 1) tidak ikut penomoran → halaman bernomor ganjil = halaman fisik genap.
    tandai-akhir-bagian()
    pagebreak(weak: true, to: "even")
    tandai-awal-bagian()

    // Heading tersembunyi hanya untuk entri Daftar Isi (tidak dirender)
    if it.at("label", default: none) != <heading-tersembunyi> {
      align(center)[
        #block(above: 0pt, below: 0pt,
          text(size: 14pt, weight: "bold")[
            #if it.numbering != none [
              BAB #counter(heading).display("1") \
            ]
            #upper(it.body)
          ]
        )
      ]
      v(0.8cm)
    }
  }

  show heading.where(level: 2): it => {
    block(above: 1.2em, below: 0.6em,
      text(size: 12pt, weight: "bold")[
        #counter(heading).display("1.1") #h(0.4em) #it.body
      ]
    )
  }

  show heading.where(level: 3): it => {
    block(above: 1.2em, below: 0.6em,
      text(size: 12pt, weight: "bold")[
        #counter(heading).display("1.1.1") #h(0.4em) #it.body
      ]
    )
  }

  show heading.where(level: 4): it => {
    block(above: 1.2em, below: 0.6em,
      text(size: 12pt, weight: "regular")[
        #counter(heading).display("1.1.1.1") #h(0.4em) #it.body
      ]
    )
  }

  // Outline (TOC) entries — spacing antar entri
  show outline.entry: set block(above: 0.5em)

  // Body
  body
}
