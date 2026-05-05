Nama: Dika Sutia Putra
NIM: 231011400412
Kelas: 06TPLE008

Jawaban untuk No 1


### 1. Sketsa Layout

Struktur tampilan aplikasi:

Scaffold
- AppBar
- Body (Container + Padding)
- ListView
- WorkshopCard (data dynamic)
- Container
- Column
- Row (Judul + Kuota)
- Row (Tanggal)
- Row (Lokasi)
- ElevatedButton (Daftar)

### 2. Alasan Pemilihan Widget

* Scaffold digunakan sebagai struktur utama halaman
* ListView digunakan agar data workshop bisa di-scroll
* Container digunakan untuk membuat tampilan card dengan custom design
* Column digunakan untuk menyusun elemen secara vertikal
* Row digunakan untuk menyusun elemen secara horizontal
* SizedBox digunakan untuk memberi jarak antar elemen
* ElevatedButton digunakan sebagai tombol aksi daftar


### 3. Kesalahan UI yang Dihindari

1. Tampilan terlalu padat sehingga sulit dibaca
2. Tidak ada hierarki visual yang membedakan informasi penting

### 4. Penjelasan UX

* Menggunakan spacing agar tampilan tidak terlalu penuh
* Judul dibuat lebih besar dan tebal agar mudah dilihat
* Informasi dikelompokkan dalam satu card
* Menggunakan icon untuk membantu pemahaman visual
* Tombol dibuat full width agar mudah diklik
* Warna background dibuat lebih soft agar nyaman di mata
