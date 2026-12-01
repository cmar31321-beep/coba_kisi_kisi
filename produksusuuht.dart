import 'produk.dart';

class Produksusuuht extends Produk {
  String? _rasa;

  Produksusuuht({
    int? id,
    String? nama,
    double? harga,
    String? rasa,
  })  : _rasa = rasa,
        super(id: id, nama: nama, harga: harga);

  String get getrasa => _rasa ?? '';
  set setrasa(String value) => _rasa = value;
}