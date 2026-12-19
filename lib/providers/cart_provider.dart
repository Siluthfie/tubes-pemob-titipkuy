import 'package:flutter/material.dart';

class CartProvider extends ChangeNotifier {
  final List _keranjang = [];
  final List _riwayat = [];

  List get keranjang => _keranjang;
  List get riwayat => _riwayat;
  int get totalItem => _keranjang.length;

  int get totalHarga {
    int total = 0;
    for (var item in _keranjang) {
      total += item['harga'] as int;
    }
    return total;
  }

  void tambahItem({
    required String namaItem,
    required String namaWarung,
    required int harga,
  }) {
    _keranjang.add({
      'namaItem': namaItem,
      'namaWarung': namaWarung,
      'harga': harga,
    });
    notifyListeners();
  }

  void hapusItem(int index) {
    _keranjang.removeAt(index);
    notifyListeners();
  }

  void checkout() {
    if (_keranjang.isEmpty) return;

    _riwayat.insert(0, {
      'items': List.from(_keranjang),
      'total': totalHarga,
      'status': 'Sedang Dititipkan',
    });

    _keranjang.clear();
    notifyListeners();
  }
}