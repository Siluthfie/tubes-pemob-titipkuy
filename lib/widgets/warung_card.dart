import 'package:flutter/material.dart';

class WarungCard extends StatelessWidget {
  final String namaWarung;

  const WarungCard({super.key, required this.namaWarung});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.amber, width: 2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.storefront, color: Colors.amber, size: 40),
          const SizedBox(height: 8),
          Text(
            namaWarung,
            style: const TextStyle(fontWeight: FontWeight.w500),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}