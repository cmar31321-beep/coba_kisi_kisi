import 'produk.dart';
import 'diskon.dart';

class Produksususteril extends Produk with Diskon {
  String? _kemasan;

  Produksususteril({
    int? id,
    String? nama,
    double? harga,
    String? kemasan,
  })  : _kemasan = kemasan,
        super(id: id, nama: nama, harga: harga);

  String get getkemasan => _kemasan ?? '';
  set setkemasan(String value) => _kemasan = value;
}