// ============================================================
// WAJIB EDIT — Kata pengantar
// ============================================================

#import "../template/lib.typ": *

// ISI KATA PENGANTAR — EDIT DI SINI
// Ringkas daftar ucapan terima kasih di bawah ini sesuai kebutuhan Anda —
// ini hanya contoh, jaga agar tetap muat 1 halaman di spasi 1,5 (standar pedoman).
#let isi(data) = [
  Puji syukur kehadirat Allah SWT atas segala rahmat dan karunia-Nya sehingga penulis dapat menyelesaikan tesis dengan judul "*#data.judul.id*" sebagai salah satu syarat untuk memperoleh gelar #data.gelar di #data.institusi.nama #data.institusi.kota.

  Dalam penyusunan tesis ini, penulis mendapat banyak bantuan, bimbingan, dan dukungan dari berbagai pihak. Oleh karena itu, pada kesempatan ini penulis ingin menyampaikan ucapan terima kasih yang sebesar-besarnya kepada:

  #enum(
    [Tuhan Yang Maha Esa atas segala rahmat dan kemudahan yang diberikan sehingga penulis dapat menyelesaikan tesis ini.],
    [Kedua orang tua dan keluarga tercinta atas doa dan dukungan tiada henti kepada penulis.],
    // Pembimbing 1 & 2 digabung satu baris (otomatis menyesuaikan bila pembimbing-2 kosong)
    [#(data.pembimbing, ..data.pembimbing-2).map(p => p.nama).join(" dan ") selaku Dosen Pembimbing yang telah memberikan bimbingan, arahan, dan motivasi selama penyusunan tesis ini.],
    [Dosen penguji atas kritik, saran, dan masukan yang konstruktif untuk penelitian dan tesis ini.],
    [Bapak dan Ibu dosen, tenaga kependidikan, rekan-rekan mahasiswa Program Magister #data.institusi.prodi, serta semua pihak yang tidak dapat disebutkan satu per satu atas bantuan dan kebersamaannya selama penulis menempuh pendidikan.],
  )

  Penulis menyadari bahwa tesis ini masih jauh dari sempurna. Oleh karena itu, kritik dan saran yang membangun sangat penulis harapkan demi perbaikan di masa yang akan datang. Semoga tesis ini dapat memberikan manfaat bagi pembaca dan perkembangan ilmu pengetahuan.

  #v(0.8cm)
  #align(right)[
    #set par(first-line-indent: 0pt)
    #data.institusi.kota, #data.tanggal #data.bulan #data.tahun \
    #data.mahasiswa.nama
  ]
]

// ============================================================
// Layout — tidak perlu diedit
// ============================================================

// halaman kosong disisipkan otomatis (bagian berikutnya mulai di halaman ganjil)
#let kata-pengantar(data) = {
  headz[KATA PENGANTAR]
  v(1cm)
  isi(data)
}
