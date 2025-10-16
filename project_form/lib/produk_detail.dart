import 'package:flutter/material.dart';

// Class utama yang bertugas menerima data (tidak ada perubahan di sini)
class ProdukDetail extends StatefulWidget {
  final String kodeProduk;
  final String namaProduk;
  final int harga;

  const ProdukDetail({
    Key? key,
    required this.kodeProduk,
    required this.namaProduk,
    required this.harga,
  }) : super(key: key);

  @override
  _ProdukDetailState createState() => _ProdukDetailState();
}

// Class State yang bertugas membangun tampilan (UI) yang lebih simpel
class _ProdukDetailState extends State<ProdukDetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Produk"),
      ),
      body: ListView(
        children: [
          Card(
            child: ListTile(
              title: Text(widget.namaProduk),
              subtitle: Text(widget.harga.toString()),
            ),
          ),
        ],
      ),
    );
  }
}