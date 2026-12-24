// ============================================================
// WAJIB EDIT — Kata pengantar
// ============================================================

#import "../template/lib.typ": *

// ISI KATA PENGANTAR — EDIT DI SINI
#let isi(data) = [
  Puji syukur kehadirat Allah SWT atas segala rahmat dan karunia-Nya sehingga penulis dapat menyelesaikan tesis dengan judul "*#data.judul.id*" sebagai salah satu syarat untuk memperoleh gelar #data.gelar di #data.institusi.nama #data.institusi.kota.

  Dalam penyusunan tesis ini, penulis mendapat banyak bantuan, bimbingan, dan dukungan dari berbagai pihak. Oleh karena itu, pada kesempatan ini penulis ingin menyampaikan ucapan terima kasih yang sebesar-besarnya kepada:

  #enum(
    [Tuhan Yang Maha Esa atas segala rahmat, kesehatan, kekuatan, dan kemudahan yang diberikan sehingga penulis dapat menyelesaikan tesis ini.],
    [Kedua orang tua dan keluarga tercinta yang selalu memberikan doa, dukungan moral, dan motivasi tiada henti kepada penulis.],
    [#data.pembimbing.nama selaku Dosen Pembimbing 1 yang telah memberikan bimbingan, arahan, ilmu, dan motivasi selama penyusunan tesis ini.],
    // Dosen Pembimbing 2 (otomatis hilang bila pembimbing-2 di data.yaml kosong)
    ..data.pembimbing-2.enumerate().map(((i, p)) => [#p.nama selaku Dosen Pembimbing #(i + 2) yang telah memberikan bimbingan, arahan, dan masukan yang berharga selama penelitian dan penyusunan tesis ini.]),
    [Dosen penguji yang telah memberikan kritik, saran, dan masukan yang konstruktif sehingga penelitian dan tesis ini menjadi lebih baik.],
    [Bapak dan Ibu dosen serta tenaga kependidikan di #data.institusi.departemen #data.institusi.nama yang telah memberikan ilmu dan bantuan selama penulis menempuh pendidikan.],
    [Rekan-rekan mahasiswa Program Magister #data.institusi.prodi atas kebersamaan dan kerja samanya selama menempuh pendidikan.],
    [Semua pihak yang tidak dapat disebutkan satu per satu yang telah membantu dalam penyelesaian tesis ini.],
  )

  Penulis menyadari bahwa tesis ini masih jauh dari sempurna. Oleh karena itu, kritik dan saran yang membangun sangat penulis harapkan demi perbaikan di masa yang akan datang. Semoga tesis ini dapat memberikan manfaat bagi pembaca dan perkembangan ilmu pengetahuan.

  #v(1cm)
  #align(right)[
    #data.institusi.kota, #data.bulan #data.tahun \
    Penulis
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
