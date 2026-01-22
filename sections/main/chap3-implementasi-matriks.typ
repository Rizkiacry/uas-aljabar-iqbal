= IMPLEMENTASI DAN HASIL

Bab ini menampilkan implementasi kode sumber dalam bahasa C++ berdasarkan desain yang telah diuraikan pada bab sebelumnya. Kode ini menggunakan array dua dimensi bergaya C (C-style two-dimensional arrays) dengan ukuran maksimum yang telah ditentukan untuk merepresentasikan matriks.

== Implementasi Kode

Berikut adalah fragmen kode kunci untuk fungsi perkalian matriks. Logika utamanya adalah tiga perulangan bersarang (nested loops) yang menghitung setiap elemen dari matriks hasil. Validasi untuk memastikan bahwa jumlah kolom matriks pertama sama dengan jumlah baris matriks kedua dilakukan sebelum proses perkalian.

#figure(
  image("../../media/penjumlahan dan pengurangan matrix-1.png", width: 90%),
  caption: [Cuplikan Kode Sumber Penjumlahan dan Pengurangan Matriks]
)

#figure(
  image("../../media/penjumlahan-pengurangan matrix-2.png", width: 90%),
  caption: [Cuplikan Kode Sumber Penjumlahan dan Pengurangan Matriks]
)

#figure(
  image("../../media/perkalian-matriks-1.png", width: 90%),
  caption: [Cuplikan Kode Sumber Perkalian Matriks (Skenario 1)]
)

#figure(
  image("../../media/perkalian-matriks-2.png", width: 90%),
  caption: [Cuplikan Kode Sumber Perkalian Matriks (Skenario 2)]
)

```cpp
// Konstanta ukuran maksimum matriks
const int MAX_SIZE = 10;

// Fungsi untuk perkalian matriks
void perkalianMatriks(
    int A[][MAX_SIZE], int rowsA, int colsA,
    int B[][MAX_SIZE], int rowsB, int colsB
) {
    if (colsA != rowsB) {
        std::cout << "Error: Perkalian matriks tidak valid." << std::endl;
        return;
    }

    int C[MAX_SIZE][MAX_SIZE]; // Matriks hasil

    for (int i = 0; i < rowsA; ++i) {
        for (int j = 0; j < colsB; ++j) {
            C[i][j] = 0;
            for (int k = 0; k < colsA; ++k) {
                C[i][j] += A[i][k] * B[k][j];
            }
        }
    }

    std::cout << "\nHasil Perkalian Matriks:" << std::endl;
    // Panggil fungsi printMatrix untuk C (perlu parameter ukuran)
    // printMatrix(C, rowsA, colsB); // Ini akan memanggil printMatrix terpisah
}
```
#figure(
  ```cpp
// Konstanta ukuran maksimum matriks
const int MAX_SIZE = 10;

// Fungsi utilitas untuk menampilkan matriks ke konsol
void printMatrix(int matrix[][MAX_SIZE], int rows, int cols) {
    for (int i = 0; i < rows; ++i) {
        for (int j = 0; j < cols; ++j) {
            std::cout << matrix[i][j] << "\t";
        }
        std::cout << std::endl;
    }
}
```,
  caption: [Fungsi Utilitas untuk Menampilkan Matriks],
)

== Hasil Program

Setelah program dikompilasi dan dijalankan, pengguna akan diminta untuk memasukkan ordo dan elemen dari dua matriks. Program kemudian akan melakukan validasi dan perhitungan, lalu menampilkan hasilnya.

#figure(
  image("../../media/hasil-penjumlahan-pengurangan1.png", width: 90%),
  caption: [Tampilan Hasil Penjumlahan dan Pengurangan Matriks (Skenario Sukses)]
)

#figure(
  image("../../media/hasil-penjumlahan-pengurangan2.png", width: 90%),
  caption: [Tampilan Hasil Penjumlahan dan Pengurangan Matriks (Skenario Error Ordo)]
)

#figure(
  image("../../media/hasil-output-perkalian-1.png", width: 90%),
  caption: [Tampilan Hasil Perkalian Matriks (Skenario Sukses)]
)

#figure(
  image("../../media/hasil-output-perkalian-2.png", width: 90%),
  caption: [Tampilan Hasil Perkalian Matriks (Skenario Error Ordo)]
)