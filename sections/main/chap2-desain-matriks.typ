= DESAIN PROGRAM

Bab ini menguraikan desain algoritmik untuk program operasi matriks, termasuk representasi data dan logika untuk setiap operasi utama.

== Representasi Data

Matriks direpresentasikan menggunakan array dua dimensi (array di dalam array) dengan tipe data `int`. Ukuran matriks (jumlah baris dan kolom) ditentukan oleh pengguna saat runtime dan disimpan dalam variabel terpisah.

== Diagram Alir (Flowchart)

Berikut adalah diagram alir yang menggambarkan logika untuk operasi matriks.

#figure(
  image("../../media/flowchart-penjumlahan-pengurangan-matriks.png", width: 60%),
  caption: [Diagram Alir Logika Penjumlahan dan Pengurangan Matriks]
)

#figure(
  image("../../media/flowchart-perkalian-matriks.png", width: 60%),
  caption: [Diagram Alir Logika Perkalian Matriks]
)

== Pseudocode

Berikut adalah pseudocode untuk operasi perkalian matriks yang menggambarkan logika perulangan bersarang.

```text
FUNCTION perkalianMatriks(A, barisA, kolomA, B, barisB, kolomB):
  // Validasi
  IF kolomA != barisB THEN
    PRINT "Error: Jumlah kolom matriks A tidak sama dengan jumlah baris matriks B."
    RETURN
  ENDIF

  // Proses Perkalian
  DECLARE C[barisA][kolomB]
  FOR i FROM 0 TO barisA-1:
    FOR j FROM 0 TO kolomB-1:
      C[i][j] = 0
      FOR k FROM 0 TO kolomA-1:
        C[i][j] = C[i][j] + A[i][k] * B[k][j]
      ENDFOR
    ENDFOR
  ENDFOR

  // Tampilkan Hasil
  PRINT "Hasil Perkalian Matriks:"
  PRINT_MATRIX(C, barisA, kolomB)
ENDFUNCTION
```
