// 2211102352 | Brian Farrel Arkana
import 'dart:io';

// Fungsi menghitung nilai FPB
int fpb352(int x352, int y352) {
  while (y352 != 0) {
    int temp352 = y352;
    y352 = x352 % y352;
    x352 = temp352;
  }
  return x352;
}

void main() {
  //Input Bilangan 1
  stdout.write("Bilangan 1: ");
  int bil1_352 = int.parse(stdin.readLineSync()!);

  //Input Bilangan 2
  stdout.write("Bilangan 2: ");
  int bil2_352 = int.parse(stdin.readLineSync()!);

  //Menghitung nilai FPB
  int hasil352 = fpb352(bil1_352, bil2_352);

  //Output
  print("FPB $bil1_352 dan $bil2_352 = $hasil352");
}
