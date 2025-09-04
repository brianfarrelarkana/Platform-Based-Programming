// 2211102352 | Brian Farrel Arkana
void main() {
  // Array 2 dimensi berupa List & bertipe int
  List<List<int>> listArray352 = [];

  // Baris 1 berisi 4 bilangan kelipatan 6 berurutan mulai dari 6
  listArray352.add(List.generate(4, (idx352) => (idx352 + 1) * 6));

  // Baris 2 berisi 5 bilangan ganjil berurutan mulai dari 3
  listArray352.add(List.generate(5, (idx352) => 3 + (idx352 * 2)));

  // Baris 3 berisi 6 bilangan pangkat 3 dari bilangan asli mulai dari 4
  listArray352.add(
    List.generate(6, (idx352) => (idx352 + 4) * (idx352 + 4) * (idx352 + 4)),
  );

  // Baris 4 berisi 7 bilangan asli berurutan beda 7 mulai dari 3
  listArray352.add(List.generate(7, (idx352) => 3 + (idx352 * 7)));

  // Output
  print("Isi List:");
  for (var baris352 in listArray352) {
    print(baris352.join(" "));
  }
}
