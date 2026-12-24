// ============================================================
// WAJIB EDIT — Biografi penulis (foto 3×4, riwayat pendidikan, kegiatan)
// ============================================================

#import "../template/lib.typ": headz

// ISI BIOGRAFI — EDIT DI SINI
#let isi(data) = [
  // Bagian 1: foto + teks yang sejajar dengan foto
  // Isi teks di sini secukupnya agar setara tinggi foto (±4 cm).
  // Teks yang terlalu panjang akan tetap di kolom kanan.
  #grid(
    columns: (3cm, 1fr),
    column-gutter: 1.5em,
    align: (top, top),

    image("../assets/figures/foto-penulis.png", width: 3cm, height: 4cm, fit: "cover"),

    // Teks sejajar foto
    [
      *#data.mahasiswa.nama* dilahirkan di [Kota Kelahiran] pada tanggal [Tanggal Bulan Tahun]. Penulis merupakan anak ke-[X] dari [Y] bersaudara dari pasangan Bapak [Nama Ayah] dan Ibu [Nama Ibu].
    ],
  )

  // Bagian 2: teks lanjutan, lebar penuh di bawah foto
  Penulis menempuh pendidikan formal di [Nama SD] (lulus tahun [XXXX]), [Nama SMP] (lulus tahun [XXXX]), dan [Nama SMA] (lulus tahun [XXXX]). Selanjutnya penulis melanjutkan pendidikan tinggi di Program Studi [Nama Prodi], [Nama Universitas] dan lulus pada tahun [XXXX] dengan gelar [Gelar].

  Pada tahun [XXXX], penulis melanjutkan pendidikan magister di Program Studi #data.institusi.prodi, #data.institusi.departemen, #data.institusi.fakultas, #data.institusi.nama dengan NRP #data.mahasiswa.nrp. Selama menempuh pendidikan magister, penulis aktif dalam kegiatan [sebutkan kegiatan akademik/organisasi] dan telah mempublikasikan hasil penelitiannya pada [sebutkan jurnal/konferensi jika ada].

  Penulis dapat dihubungi melalui email: [alamat email].
]

// ============================================================
// Layout — tidak perlu diedit
// ============================================================

#let biodata-penulis(data) = {
  headz[BIOGRAFI PENULIS]
  v(1cm)
  isi(data)
}
