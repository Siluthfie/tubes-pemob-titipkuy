import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier {
  String _namaUser = 'Mahasiswa Polindra';
  int _saldo = 50000;

  String get namaUser => _namaUser;
  int get saldo => _saldo;

  void ubahNama(String namaBaru) {
    if (namaBaru.trim().isNotEmpty) {
      _namaUser = namaBaru.trim();
      notifyListeners();
    }
  }

  void topUpSaldo(int nominal) {
    _saldo += nominal;
    notifyListeners();
  }

  bool bayarPesanan(int totalBayar) {
    if (_saldo >= totalBayar) {
      _saldo -= totalBayar;
      notifyListeners();
      return true;
    }
    return false;
  }
}