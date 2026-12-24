// ============================================================
// WAJIB EDIT — BAB 3: Metodologi Penelitian
// ============================================================

#import "../../template/lib.typ": entry-fields

= METODOLOGI PENELITIAN

// Setiap bab Tesis diawali paragraf pengantar yang menyebut seluruh subbabnya.
Pada bab ini dijelaskan mengenai metodologi penelitian yang digunakan sebagai panduan agar penelitian berjalan sistematis dan terstruktur, meliputi metode yang digunakan, instrumen penelitian, bahan dan peralatan, serta jadwal kegiatan penelitian.

== Metode yang Digunakan

Penelitian ini menggunakan pendekatan _Design Thinking_ dalam proses pengembangan antarmuka dan pengalaman pengguna aplikasi “Aicareer”. Pendekatan ini dipilih karena berfokus pada eksplorasi solusi secara kreatif dan iteratif dengan menempatkan pengalaman dan kebutuhan pengguna sebagai prioritas utama dalam merespons setiap permasalahan yang dihadapi.

Lorem Ipsum Dolor Sit Amet.

=== _Empathize_

Fase ini bertujuan membangun pemahaman yang mendalam terhadap pengguna aplikasi Aicareer. Fokus utama fase _Empathize_ adalah menggali data kuantitatif dan kualitatif untuk memahami motivasi, kendala, serta kebutuhan pengguna dalam mempersiapkan karir di era digital. Proses pengumpulan data dilakukan melalui metode survei, observasi, dan wawancara dengan pengguna. Hasil dari tahap ini berupa temuan permasalahan (_pain point_) yang dialami pengguna dalam proses persiapan karir, yang menjadi dasar analisis pada tahap _Define_.

Lorem Ipsum Dolor Sit Amet.

=== _Define_

Lorem Ipsum Dolor Sit Amet.

=== _Ideate_

Lorem Ipsum Dolor Sit Amet.

=== Lorem Ipsum Dolor Sit Amet.

Lorem Ipsum Dolor Sit Amet.

== Instrumen Penelitian

Pada penelitian ini, instrumen yang digunakan meliputi panduan pertanyaan wawancara yang dirancang untuk menggali informasi secara mendalam terkait kebutuhan pengguna, tantangan dalam proses pengembangan karir, serta validasi terhadap solusi yang ditawarkan oleh sistem Aicareer. Sebagai kelanjutan dari riset kebutuhan pengguna tahap awal, pengumpulan data pada penelitian tesis ini dilakukan melalui _in-depth interview_ kepada sepuluh pengguna yang terdiri dari lima mahasiswa tingkat akhir dan lima _fresh graduate_, yang mewakili dua kelompok pengguna yang berada pada fase transisi menuju dunia kerja, serta wawancara dengan seorang praktisi _Human Resource_ (HR).

=== Pengukuran _Usability_

// CONTOH PERSAMAAN
// - Matematika di dalam kalimat (inline): $x$ — tanpa spasi setelah/sebelum tanda $.
// - Persamaan terpisah (display): $ ... $ — DENGAN spasi setelah/sebelum tanda $.
//   Otomatis bernomor per bab di kanan, mis. (3.1). Beri label <eq-...> lalu
//   rujuk dengan @eq-... → "Persamaan (3.1)".
// - Persamaan tanpa nomor: #math.equation(block: true, numbering: none, $ ... $)
// - Keterangan simbol setelah persamaan memakai entry-fields (rata titik dua).
Tingkat kebergunaan purwarupa diukur menggunakan _System Usability Scale_ (SUS) yang terdiri dari sepuluh pernyataan dengan skala Likert $1$ sampai $5$. Skor SUS setiap responden dihitung menggunakan @eq-sus.

$ "SUS" = 2.5 times (sum_(i in {1, 3, 5, 7, 9}) (s_i - 1) + sum_(i in {2, 4, 6, 8, 10}) (5 - s_i)) $ <eq-sus>

#par(first-line-indent: 0pt)[dengan:]
#[
  #set par(justify: false)
  #entry-fields(
    (
      ([$"SUS"$], [skor _System Usability Scale_ satu responden (rentang $0$–$100$),]),
      ([$s_i$], [skor jawaban responden pada pernyataan ke-$i$, dengan $s_i in {1, 2, 3, 4, 5}$.]),
    ),
    col-widths: (1.5cm, 0.5cm, 1fr),
    row-gutter: 0.85em,
  )
]

Skor akhir purwarupa merupakan rata-rata skor SUS dari $n$ responden sebagaimana ditunjukkan pada @eq-sus-rata. Purwarupa dinyatakan dapat diterima apabila $overline("SUS") >= 68$.

$ overline("SUS") = 1/n sum_(j=1)^n "SUS"_j $ <eq-sus-rata>

Untuk persamaan yang terdiri dari beberapa baris, gunakan `\` sebagai pemisah baris dan `&` sebagai titik penyejajaran, seperti pada @eq-cosine berikut.

$ s(bold(u), bold(v)) &= (bold(u) dot bold(v)) / (||bold(u)|| thin ||bold(v)||) \
  &= (sum_(k=1)^m u_k v_k) / (sqrt(sum_(k=1)^m u_k^2) thin sqrt(sum_(k=1)^m v_k^2)) $ <eq-cosine>

Persamaan yang tidak perlu dirujuk dapat ditulis tanpa nomor, misalnya definisi norma vektor berikut.

#math.equation(block: true, numbering: none, $ ||bold(u)|| = sqrt(bold(u) dot bold(u)) $)

== Bahan dan Peralatan yang Digunakan

Dalam pelaksanaan penelitian ini, peneliti menggunakan sejumlah bahan dan peralatan untuk mendukung proses pengembangan antarmuka dan pengalaman pengguna aplikasi “Aicareer”. Instrumen penelitian mencakup alat bantu untuk perancangan desain, dokumentasi, serta pengujian prototipe fungsional. Seluruh kebutuhan tersebut diklasifikasikan ke dalam dua kategori utama, yaitu perangkat keras dan perangkat lunak.

=== Perangkat Keras

Perangkat keras yang digunakan dalam penelitian ini mencakup perangkat komputasi utama untuk menjalankan dan mengembangkan aplikasi berupa laptop serta perangkat pendukung lainnya. Spesifikasi perangkat keras disajikan pada @tabel-spesifikasi-perangkat-keras.

#figure(
  table(
    columns: (1fr, 2fr),
    inset: 6pt,
    stroke: 0.5pt,
    fill: (_, row) => if row == 0 { rgb("#D9D9D9") } else { none },
    align: (col, row) => if row == 0 { center } else if col == 0 { left } else { left },
    [*Komponen*], [*Spesifikasi*],
    [Tipe], [Legion 5 15IAH7],
    [Processor], [Intel Core i5 12500H],
    [RAM], [DDR5 (SO-DIMM) 16.0 GB],
    [Storage], [SSD 512 GB],
    [Layar], [15.6" FHD (1920×1080) IPS 300nits Anti-glare, 165Hz, 100% sRGB, Dolby Vision, G-SYNC, DC dimmer],
    [Sistem Operasi], [Windows 11 Home],
  ),
  caption: [Spesifikasi Perangkat Keras],
  supplement: [Tabel],
) <tabel-spesifikasi-perangkat-keras>

=== Perangkat Lunak

Lorem Ipsum Dolor Sit Amet.

== Jadwal Kegiatan Penelitian

// Opsional. Hapus subbab ini jika tidak diperlukan.
Penelitian ini direncanakan berlangsung selama enam bulan, terhitung mulai bulan Maret hingga September 2026. Rincian lini masa pengerjaan penelitian disajikan pada @tabel-lini-masa.

#figure(
  table(
    columns: (1cm, 5fr, 0.7fr, 0.7fr, 0.7fr, 0.7fr, 0.7fr, 0.7fr, 0.7fr),
    inset: 6pt,
    stroke: 0.5pt,
    fill: (col, row) => {
      let jadwal = (
        (1,2),
        (2,3),
        (3,4),
        (4,4),(4,5),(4,6),
        (5,5),(5,6),
        (6,6),(6,7),(6,8),
        (7,4),(7,5),(7,6),(7,7),(7,8),
      )
      if row == 0 { rgb("#D9D9D9") }
      else if jadwal.any(p => p.at(0) == row and p.at(1) == col) { rgb("#9CC2E5") }
      else { none }
    },
    align: (col, row) => if row == 0 or col == 0 { center } else if col == 1 { left } else { center },
    [*No*], [*Aktivitas*], [*Mar*], [*Apr*], [*Mei*], [*Jun*], [*Jul*], [*Agu*], [*Sep*],
    [1], [Studi literatur], [], [], [], [], [], [], [],
    [2], [Empati konteks permasalahan], [], [], [], [], [], [], [],
    [3], [Definisi spesifikasi kebutuhan], [], [], [], [], [], [], [],
    [4], [Ideasi solusi], [], [], [], [], [], [], [],
    [5], [Pembuatan purwarupa solusi], [], [], [], [], [], [], [],
    [6], [Evaluasi], [], [], [], [], [], [], [],
    [7], [Penulisan tesis], [], [], [], [], [], [], [],
  ),
  caption: [Lini Masa Pengerjaan Tesis],
  supplement: [Tabel],
) <tabel-lini-masa>
