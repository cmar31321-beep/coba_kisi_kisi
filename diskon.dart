mixin Diskon {
  double _hargadiskon = 0;

  double get gethargadiskon => _hargadiskon;
  set sethargadiskon(double value) => _hargadiskon = value;

  double hargaDiskon(int persen, double harga) {
    return harga - (harga * persen / 100);
  }
}