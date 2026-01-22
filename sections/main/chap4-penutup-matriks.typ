= PENUTUP

== Kesimpulan

Proyek ini telah berhasil mengimplementasikan program operasi dasar matriks—penjumlahan, pengurangan, dan perkalian—menggunakan bahasa pemrograman C++. Representasi matriks menggunakan array dua dimensi bergaya C (C-style two-dimensional arrays) dengan ukuran maksimum yang telah ditentukan, memungkinkan pemrosesan matriks dalam batasan tersebut. Program yang dibuat mampu melakukan validasi ordo matriks untuk memastikan bahwa operasi matematika yang dilakukan sesuai dengan aturan aljabar linear.

Logika utama untuk setiap operasi diimplementasikan menggunakan perulangan bersarang (nested loops), yang secara efektif memanipulasi elemen-elemen matriks sesuai dengan definisinya. Proyek ini menjadi landasan yang baik untuk memahami bagaimana konsep matematika abstrak dapat diterjemahkan menjadi solusi perangkat lunak yang konkret dan fungsional.

== Saran

Untuk pengembangan lebih lanjut, program ini dapat diperluas dengan beberapa cara:
+   Menambahkan operasi matriks lainnya seperti transpose, determinan, dan invers.
+   Mengimplementasikan penanganan error yang lebih _robust_, misalnya untuk input non-numerik.
+   Menggunakan _template_ C++ untuk memungkinkan operasi matriks dengan tipe data yang berbeda (misalnya, `float` atau `double`).
+   Membungkus logika matriks ke dalam sebuah `class` untuk menerapkan prinsip-prinsip pemrograman berorientasi objek (OOP).
