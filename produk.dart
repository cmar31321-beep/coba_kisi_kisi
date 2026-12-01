abstract class Produk {
  int? _id;
  String? _nama;
  double? _berat;
  double? _harga;

  Produk({int? id, String? nama, double? berat, double? harga})
      : _id = id,
        _nama = nama,
        _berat = berat,
        _harga = harga;

  int get getid => _id ?? 0;
  set setid(int value) => _id = value;

  String get getnama => _nama ?? '';
  set setnama(String value) => _nama = value;

  double get getberat => _berat ?? 0;
  set setberat(double value) => _berat = value;

  double get getharga => _harga ?? 0;
  set setharga(double value) => _harga = value;
}