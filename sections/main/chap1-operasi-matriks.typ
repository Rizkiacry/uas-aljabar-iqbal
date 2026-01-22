= OPERASI MATRIKS

== Latar Belakang

Matriks merupakan konsep fundamental dalam matematika dan ilmu komputer yang digunakan untuk merepresentasikan data dalam bentuk baris dan kolom. Aplikasinya sangat luas, mencakup bidang-bidang seperti grafika komputer untuk transformasi objek, analisis data, kecerdasan buatan, dan penyelesaian sistem persamaan linear. Operasi dasar pada matriks, seperti penjumlahan, pengurangan, dan perkalian, adalah fondasi penting untuk berbagai algoritma komputasi yang lebih kompleks.

Pengembangan program untuk melakukan operasi matriks menggunakan C++ memberikan pemahaman praktis tentang bagaimana konsep matematika diimplementasikan ke dalam kode. Proyek ini berfokus pada pembuatan dua program terpisah: satu untuk operasi penjumlahan dan pengurangan matriks, dan satu lagi untuk perkalian. Melalui implementasi ini, pembaca akan mempelajari cara merepresentasikan matriks menggunakan array dua dimensi dan menerapkan algoritma untuk setiap operasi sesuai dengan aturan matematika yang berlaku, termasuk validasi dimensi matriks agar operasi dapat dilakukan.

== Tujuan

+ Memahami cara merepresentasikan matriks dalam C++ menggunakan array dua dimensi.
+ Mengimplementasikan algoritma untuk operasi penjumlahan dan pengurangan antara dua matriks.
+ Mengimplementasikan algoritma untuk operasi perkalian antara dua matriks.
+ Mengembangkan antarmuka baris perintah (CLI) yang interaktif untuk menerima input matriks dari pengguna dan menampilkan hasilnya ke konsol.

== Manfaat

+ Pemahaman praktis tentang penerapan konsep aljabar linear ke dalam logika pemrograman.
+ Kemampuan untuk bekerja dengan dan memanipulasi struktur data array dua dimensi secara efektif.
+ Pengalaman dalam merancang algoritma yang didasarkan pada aturan-aturan matematika yang ketat.
+ Membangun fondasi untuk mempelajari topik-topik komputasi yang lebih lanjut, seperti grafika komputer, analisis numerik, dan pembelajaran mesin.

== Batasan Masalah

+ Program penjumlahan dan pengurangan hanya dapat memproses matriks dengan ordo (jumlah baris dan kolom) yang identik.
+ Program perkalian matriks hanya dapat diproses jika jumlah kolom pada matriks pertama sama dengan jumlah baris pada matriks kedua.
+ Ukuran maksimum matriks dibatasi oleh konstanta dalam kode untuk mencegah alokasi memori yang berlebihan pada stack.
+ Program tidak menyertakan operasi matriks yang lebih kompleks seperti determinan, invers, atau transpose.
+ Data matriks bersifat sementara dan hanya ada selama program dieksekusi; tidak ada mekanisme penyimpanan data ke file.
