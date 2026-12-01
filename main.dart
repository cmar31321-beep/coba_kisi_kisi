import 'dart:io';
import 'produk.dart';
import 'produksususteril.dart';
import 'produksusuuht.dart';

void main() {
  List<Produk> katalog = [];
  int nomor = 1;

  while (true) {
    print('\n--Supermarket Apa Adanya--');
    print('(1) Tambah Produk');
    print('(2) Lihat Produk');
    print('(3) Hapus Produk');
    print('(0) Keluar');
    stdout.write('Pilih menu: ');
    String? pilihanMenu = stdin.readLineSync()?.trim();

    if (pilihanMenu == '1') {
      tambahProduk(katalog, nomor);
      nomor++;
    } else if (pilihanMenu == '2') {
      lihatProduk(katalog);
    } else if (pilihanMenu == '3') {
      hapusProduk(katalog);
    } else if (pilihanMenu == '0') {
      print('Terima kasih telah menggunakan aplikasi.');
      break;
    } else {
      print('Pilihan menu tidak valid.');
    }
  }
}

void tambahProduk(List<Produk> katalog, int idBaru) {
  print('\nPilih Jenis Produk:');
  print('(1) Produk Susu Steril');
  print('(2) Produk Susu UHT');
  stdout.write('Pilihan jenis: ');
  String? jenis = stdin.readLineSync()?.trim();

  if (jenis == '1') {
    stdout.write('Nama Produk: ');
    String nama = stdin.readLineSync() ?? '';

    stdout.write('Harga Produk: ');
    double harga = double.tryParse(stdin.readLineSync()?.trim() ?? '') ?? 0;

    print('Kemasan:');
    print('1. Kaca');
    print('2. Kaleng');
    stdout.write('Pilih kemasan (1/2): ');
    String? inputKemasan = stdin.readLineSync()?.trim();
    String kemasan = '';
    if (inputKemasan == '1') {
      kemasan = 'Kaca';
    } else if (inputKemasan == '2') {
      kemasan = 'Kaleng';
    }

    stdout.write('Apakah ada diskon? (ya/tidak): ');
    String adaDiskon = (stdin.readLineSync() ?? '').trim().toLowerCase();
    int persenDiskon = 0;

    if (adaDiskon == 'ya') {
      stdout.write('Masukkan persentase diskon (angka saja, tanpa %): ');
      persenDiskon = int.tryParse(stdin.readLineSync()?.trim() ?? '') ?? 0;
    }

    Produksususteril produkSteril = Produksususteril(
      id: idBaru,
      nama: nama,
      harga: harga,
      kemasan: kemasan,
    );

    if (persenDiskon > 0) {
      double hasilDiskon = produkSteril.hargaDiskon(persenDiskon, harga);
      produkSteril.sethargadiskon = hasilDiskon;
    }

    katalog.add(produkSteril);
    print('Produk berhasil ditambahkan');
  } else if (jenis == '2') {
    stdout.write('Nama Produk: ');
    String nama = stdin.readLineSync() ?? '';

    stdout.write('Harga Produk: ');
    double harga = double.tryParse(stdin.readLineSync()?.trim() ?? '') ?? 0;

    stdout.write('Rasa Produk: ');
    String rasa = stdin.readLineSync() ?? '';

    Produksusuuht produkUht = Produksusuuht(
      id: idBaru,
      nama: nama,
      harga: harga,
      rasa: rasa,
    );

    katalog.add(produkUht);
    print('Produk berhasil ditambahkan');
  } else {
    print('Jenis produk tidak dikenal.');
  }
}

void lihatProduk(List<Produk> katalog) {
  if (katalog.isEmpty) {
    print('Katalog masih kosong');
    return;
  }

  print('\n--- Daftar Produk ---');
  int no = 1;
  for (var item in katalog) {
    if (item is Produksususteril) {
      String infoDiskon = item.gethargadiskon > 0
          ? '${item.gethargadiskon}'
          : 'Tidak ada Diskon';
      print(
        '$no. id : ${item.getid} | ${item.getnama} | ${item.getharga} | ${item.getkemasan} | $infoDiskon',
      );
    } else if (item is Produksusuuht) {
      print(
        '$no. id : ${item.getid} | ${item.getnama} | ${item.getharga} | ${item.getrasa}',
      );
    }
    no++;
  }
}

void hapusProduk(List<Produk> katalog) {
  lihatProduk(katalog);
  if (katalog.isEmpty) {
    return;
  }

  stdout.write('\nMasukkan ID produk yang ingin dihapus: ');
  int? idCari = int.tryParse(stdin.readLineSync()?.trim() ?? '');

  int indexDitemukan = -1;
  for (int i = 0; i < katalog.length; i++) {
    if (katalog[i].getid == idCari) {
      indexDitemukan = i;
      break;
    }
  }

  if (indexDitemukan == -1) {
    print('Produk tidak ada dalam list');
    return;
  }

  Produk target = katalog[indexDitemukan];
  stdout.write('Apakah Anda yakin hapus produk ${target.getnama}? (ya/tidak): ');
  String konfirmasi = (stdin.readLineSync() ?? '').trim().toLowerCase();

  if (konfirmasi == 'ya') {
    katalog.removeAt(indexDitemukan);
    print('Produk berhasil dihapus');
  } else {
    print('Produk tidak jadi dihapus');
  }
}