import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tubes_titipkuy/providers/cart_provider.dart';

class ItemCard extends StatelessWidget {
  final String namaItem;
  final String namaWarung;
  final int harga;
  final IconData ikonPilihan;

  const ItemCard({
    super.key,
    required this.namaItem,
    required this.namaWarung,
    required this.harga,
    required this.ikonPilihan,
  });

  String _formatRupiah(int nominal) {
    String str = nominal.toString();
    String result = '';
    int count = 0;
    for (int i = str.length - 1; i >= 0; i--) {
      result = str[i] + result;
      count++;
      if (count == 3 && i != 0) {
        result = '.$result';
        count = 0;
      }
    }
    return 'Rp $result';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: Colors.amber.shade50,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(ikonPilihan, color: Colors.amber.shade800, size: 30),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  namaItem,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 2),
                Text(
                  namaWarung,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
                const SizedBox(height: 4),
                Text(
                  _formatRupiah(harga),
                  style: TextStyle(
                    color: Colors.amber.shade900,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.add_box_rounded, color: Colors.amber, size: 30),
            onPressed: () {
              context.read<CartProvider>().tambahItem(
                    namaItem: namaItem,
                    namaWarung: namaWarung,
                    harga: harga,
                  );
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('$namaItem ditambahkan ke keranjang'),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}