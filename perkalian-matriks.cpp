#include <iostream>

const int MAX_SIZE = 10;

void printMatrix(int matrix[][MAX_SIZE], int rows, int cols) {
    for (int i = 0; i < rows; ++i) {
        for (int j = 0; j < cols; ++j) {
            std::cout << matrix[i][j] << "\t";
        }
        std::cout << std::endl;
    }
}

int main() {
    int A[MAX_SIZE][MAX_SIZE], B[MAX_SIZE][MAX_SIZE], C[MAX_SIZE][MAX_SIZE];
    int rowsA, colsA, rowsB, colsB;

    std::cout << "Masukkan ordo matriks A (baris kolom): ";
    std::cin >> rowsA >> colsA;

    std::cout << "Masukkan ordo matriks B (baris kolom): ";
    std::cin >> rowsB >> colsB;

    if (rowsA > MAX_SIZE || colsA > MAX_SIZE || rowsB > MAX_SIZE || colsB > MAX_SIZE) {
        std::cout << "Error: Ordo matriks melebihi ukuran maksimum " << MAX_SIZE << std::endl;
        return 1;
    }

    if (colsA != rowsB) {
        std::cout << "Error: Perkalian matriks A(m,n) dan B(o,p) hanya bisa jika n = o." << std::endl;
        return 1;
    }

    std::cout << "Masukkan elemen matriks A:" << std::endl;
    for (int i = 0; i < rowsA; ++i) {
        for (int j = 0; j < colsA; ++j) {
            std::cin >> A[i][j];
        }
    }

    std::cout << "Masukkan elemen matriks B:" << std::endl;
    for (int i = 0; i < rowsB; ++i) {
        for (int j = 0; j < colsB; ++j) {
            std::cin >> B[i][j];
        }
    }

    // Perkalian
    for (int i = 0; i < rowsA; ++i) {
        for (int j = 0; j < colsB; ++j) {
            C[i][j] = 0;
            for (int k = 0; k < colsA; ++k) {
                C[i][j] += A[i][k] * B[k][j];
            }
        }
    }

    std::cout << "\nHasil Perkalian Matriks A * B:" << std::endl;
    printMatrix(C, rowsA, colsB);

    return 0;
}
