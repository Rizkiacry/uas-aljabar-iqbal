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
    int A[MAX_SIZE][MAX_SIZE], B[MAX_SIZE][MAX_SIZE], C_sum[MAX_SIZE][MAX_SIZE], C_diff[MAX_SIZE][MAX_SIZE];
    int rowsA, colsA, rowsB, colsB;

    std::cout << "Masukkan ordo matriks A (baris kolom): ";
    std::cin >> rowsA >> colsA;

    std::cout << "Masukkan ordo matriks B (baris kolom): ";
    std::cin >> rowsB >> colsB;

    if (rowsA > MAX_SIZE || colsA > MAX_SIZE || rowsB > MAX_SIZE || colsB > MAX_SIZE) {
        std::cout << "Error: Ordo matriks melebihi ukuran maksimum " << MAX_SIZE << std::endl;
        return 1;
    }

    if (rowsA != rowsB || colsA != colsB) {
        std::cout << "Error: Penjumlahan dan pengurangan hanya bisa untuk matriks berordo sama." << std::endl;
        return 1;
    }

    std::cout << "Masukkan elemen matriks A:" << std::endl;
    for (int i = 0; i < rowsA; ++i) {
        for (int j = 0; j < colsA; ++j) {
            std::cin >> A[i][j];
        }
    }

    std::cout << "Masukkan elemen matriks B:" << std::endl;
    for (int i = 0; i < rowsA; ++i) {
        for (int j = 0; j < colsA; ++j) {
            std::cin >> B[i][j];
        }
    }

    // Penjumlahan
    for (int i = 0; i < rowsA; ++i) {
        for (int j = 0; j < colsA; ++j) {
            C_sum[i][j] = A[i][j] + B[i][j];
        }
    }

    // Pengurangan
    for (int i = 0; i < rowsA; ++i) {
        for (int j = 0; j < colsA; ++j) {
            C_diff[i][j] = A[i][j] - B[i][j];
        }
    }

    std::cout << "\nHasil Penjumlahan Matriks A + B:" << std::endl;
    printMatrix(C_sum, rowsA, colsA);

    std::cout << "\nHasil Pengurangan Matriks A - B:" << std::endl;
    printMatrix(C_diff, rowsA, colsA);

    return 0;
}
