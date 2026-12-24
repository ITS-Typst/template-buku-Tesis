// ============================================================
// AUTO — Figure algoritma (pseudocode) gaya LaTeX algorithm/algorithmic
// ============================================================
// Tampilan: garis atas tebal → "Algoritma 4.1 Judul" → garis tipis →
// Require/Ensure → baris bernomor (1:, 2:, …) dengan indentasi blok →
// garis bawah. Masuk ke Daftar Algoritma.
//
// Penggunaan — setiap argumen posisi adalah SATU baris; blok bersarang
// dibuat dengan helper algo-for / algo-forall / algo-while / algo-if:
//
//   #kode-semu(
//     caption: "Algoritma Deteksi Format Multi-Kriteria",
//     require: [File input $f$, _Registry parser_ $P$, _Threshold_ $theta$, $epsilon$],
//     ensure: [_Parser_ terpilih $p^*$, Skor pembobotan $S^*$],
//     algo-forall($p_i in P$,
//       $S[p_i] <- 0.3 dot F_"sig" (f, p_i) + 0.4 dot F_"ns" (f, p_i)$,
//     ),
//     [$p^* <- arg max_(p in P) S[p]$; #h(1em) $S^* <- S[p^*]$],
//     algo-if($S^* < theta$, algo-return(algo-fn("ManualSelection"))),
//     algo-if($Delta S < epsilon$, algo-call("TriggerAmbiguityWarning")),
//     algo-return[$p^*, S^*$],
//   ) <alg-deteksi>
//
// Helper:
//   algo-for(kondisi, ..baris)            → for … do … end for
//   algo-forall(kondisi, ..baris)         → for all … do … end for
//   algo-while(kondisi, ..baris)          → while … do … end while
//   algo-if(kondisi, ..baris, lain: ())   → if … then … [else …] end if
//   algo-return(nilai)                    → return nilai
//   algo-fn("Nama")                       → NAMA (small caps)
//   algo-call("Nama", ..argumen)          → NAMA(argumen)

// ---------- Helper teks ----------

// Small caps sintetis (Times New Roman tidak punya fitur smcp):
// huruf kecil → kapital 80%, huruf kapital tetap.
#let _smallcaps(s) = {
  for c in s.clusters() {
    if lower(c) == c and upper(c) != c { text(size: 0.8em, upper(c)) } else { c }
  }
}

#let algo-fn(nama) = _smallcaps(nama)
#let algo-call(nama, ..args) = {
  _smallcaps(nama) + [(] + args.pos().map(a => [#a]).join([, ], default: []) + [)]
}
#let algo-return(nilai) = [*return* #nilai]

// ---------- Struktur blok ----------
// Setiap baris disimpan sebagai (indent: n, body: content).

#let _norm(items) = {
  let out = ()
  for it in items {
    if type(it) == array { out += it } else { out.push((indent: 0, body: it)) }
  }
  out
}

#let _blok(kepala, isi, penutup) = {
  let out = ((indent: 0, body: kepala),)
  out += _norm(isi).map(b => (indent: b.indent + 1, body: b.body))
  out.push((indent: 0, body: penutup))
  out
}

#let algo-for(kondisi, ..isi) = _blok([*for* #kondisi *do*], isi.pos(), [*end for*])
#let algo-forall(kondisi, ..isi) = _blok([*for all* #kondisi *do*], isi.pos(), [*end for*])
#let algo-while(kondisi, ..isi) = _blok([*while* #kondisi *do*], isi.pos(), [*end while*])
#let algo-if(kondisi, ..isi, lain: ()) = {
  let lain = if type(lain) == array { lain } else { (lain,) }
  if lain.len() == 0 {
    _blok([*if* #kondisi *then*], isi.pos(), [*end if*])
  } else {
    let atas = _blok([*if* #kondisi *then*], isi.pos(), [*else*])
    atas + _norm(lain).map(b => (indent: b.indent + 1, body: b.body)) + ((indent: 0, body: [*end if*]),)
  }
}

// ---------- Figure ----------

// Show rule tampilan (dipasang global di template.typ agar figure tetap
// bisa diberi label <...> dan dirujuk dengan @...):
//   show figure.where(kind: "kode-semu"): gaya-kode-semu
#let gaya-kode-semu(it) = block(width: 100%, {
  set align(left)
  set par(justify: false, first-line-indent: 0pt, leading: 0.5em, spacing: 0.5em)
  line(length: 100%, stroke: 0.8pt)
  v(-0.2em)
  it.caption
  v(-0.25em)
  line(length: 100%, stroke: 0.5pt)
  v(-0.2em)
  it.body
  v(-0.2em)
  line(length: 100%, stroke: 0.5pt)
})

#let kode-semu(caption: "", require: none, ensure: none, ..baris) = {
  let lebar-no = 1.6em    // kolom nomor baris
  let langkah = 1.2em     // lebar satu tingkat indentasi

  let kepala(label, isi) = par(hanging-indent: 1em)[*#label:* #isi]

  let isi = {
    if require != none { kepala("Require", require) }
    if ensure != none { kepala("Ensure", ensure) }
    for (i, b) in _norm(baris.pos()).enumerate() {
      let geser = b.indent * langkah
      par(hanging-indent: lebar-no + geser)[#box(width: lebar-no - 0.5em,
        align(right, text(size: 0.75em)[#(i + 1):]))#h(0.5em)#h(geser)#b.body]
    }
  }

  figure(
    kind: "kode-semu",
    supplement: [Algoritma],
    caption: caption,
    isi,
  )
}
