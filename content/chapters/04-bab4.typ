// ============================================================
// WAJIB EDIT — BAB 4: Hasil dan Pembahasan
// ============================================================

#import "../../template/lib.typ": kode-sumber, kode-semu, algo-forall, algo-if, algo-return, algo-call

= HASIL DAN PEMBAHASAN

// Setiap bab Tesis diawali paragraf pengantar yang menyebut seluruh subbabnya.
Pada bab ini dijelaskan mengenai hasil dan pembahasan dari penelitian yang telah dilakukan, meliputi antarmuka pengguna iterasi pertama beserta pembahasannya.

== Antarmuka Pengguna Iterasi Pertama (_Functionality_)

Pada tahap ini, pengembangan aplikasi Aicareer dilakukan menggunakan pendekatan _Design Thinking_, dengan fokus utama pada pengujian fungsionalitas sistem serta kesesuaian fitur terhadap kebutuhan pengguna. Selain itu, beberapa solusi yang telah dirancang pada tahap awal disesuaikan dan disempurnakan kembali berdasarkan hasil riset lanjutan serta ruang lingkup penelitian tesis ini.

=== _Empathize_

Pada tahap _Empathize_, penelitian dilakukan untuk memperoleh pemahaman mendalam mengenai kebutuhan dan permasalahan yang dialami pengguna agar aplikasi Aicareer dapat memberikan solusi yang sesuai dengan kebutuhan pengguna. Lorem Ipsum Dolor Sit Amet.

=== Lorem Ipsum Dolor Sit Amet

Lorem Ipsum Dolor Sit Amet.

=== Hasil Penelitian

Algoritma pencarian jalur karir yang digunakan dalam sistem dapat dideskripsikan sebagai berikut.

// Setiap argumen posisi = satu baris bernomor; blok bersarang memakai
// algo-for / algo-forall / algo-while / algo-if (lihat template/algoritma.typ).
#kode-semu(
  caption: "Algoritma Rekomendasi Jalur Karir",
  require: [Profil pengguna $P$, basis data karir $K$, jumlah rekomendasi $k$],
  ensure: [Daftar rekomendasi karir terurut $R$],
  [$bold(u) <- #algo-call("VektorPengguna", $P$)$],
  algo-forall($c in K$,
    [$bold(v)_c <- #algo-call("VektorKarir", $c$)$],
    [$s(c) <- #algo-call("CosineSimilarity", $bold(u)$, $bold(v)_c$)$],
  ),
  [$R <- #algo-call("UrutkanMenurun", $K$, $s$)$],
  algo-if($|R| > k$,
    [$R <- R[1..k]$],
  ),
  algo-return($R$),
) <kode-algoritma-rekomendasi>

Berdasarkan @kode-algoritma-rekomendasi, kompleksitas algoritma adalah O(|K| log |K|) dengan |K| adalah jumlah karir dalam basis data.

=== Hasil Penelitian A

Lorem Ipsum Dolor Sit Amet.

=== Hasil Penelitian B

Lorem Ipsum Dolor Sit Amet.

== Pembahasan

Lorem Ipsum Dolor Sit Amet.

=== Pembahasan A

Implementasi algoritma rekomendasi dilakukan menggunakan bahasa Python dengan memanfaatkan pustaka `scikit-learn` untuk menghitung kemiripan kosinus.

#kode-sumber(caption: "Implementasi Fungsi Rekomendasi Karir")[
  ```python
  from sklearn.metrics.pairwise import cosine_similarity
  import numpy as np

  def rekomendasikan_karir(profil_pengguna, basis_data_karir, top_k=5):
      skor = cosine_similarity([profil_pengguna], basis_data_karir)[0]
      indeks_terurut = np.argsort(skor)[::-1]
      return indeks_terurut[:top_k]
  ```
] <kode-rekomendasi-karir>

Fungsi pada @kode-rekomendasi-karir menerima vektor profil pengguna dan matriks basis data karir, kemudian mengembalikan indeks dari `top_k` karir dengan skor tertinggi.

=== Pembahasan B

Lorem Ipsum Dolor Sit Amet.
