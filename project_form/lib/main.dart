import 'package:flutter/material.dart';
import 'package:project_form/produk_detail.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const ProdukForm(title: 'Flutter Demo Home Page'),
    );
  }
}


class ProdukForm extends StatefulWidget {
  const ProdukForm({Key? key, required String title}) : super(key: key);

  @override
  _ProdukFormState createState() => _ProdukFormState();

}

class _ProdukFormState extends State<ProdukForm> {
final _kodeProdukTextboxController = TextEditingController();
final _namaProdukTextboxController = TextEditingController();
final _hargaProdukTextboxController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 8, 16, 90),
        title: const Text('Form Produk', style: TextStyle(color: Colors.white )),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _textboxKodeProduk(),
            _textboxNamaProduk(),
            _textboxHargaProduk(),
            _tombolSimpan()
          ],
        ),
      ),
    );
  }

  _textboxKodeProduk() {
    return TextField(
decoration: const InputDecoration(labelText: "Kode Produk"),
controller: _kodeProdukTextboxController,
);
}

  _textboxNamaProduk() {
    return TextField(
      decoration: const InputDecoration(labelText: "Nama Produk"),
      controller: _namaProdukTextboxController,
    );
  }

  _textboxHargaProduk() {
    return TextField(
      decoration: const InputDecoration(labelText: "Harga"),
      controller: _hargaProdukTextboxController,
    );
  }

      _tombolSimpan() {
        return ElevatedButton(
          onPressed: () {
            String kodeProduk = _kodeProdukTextboxController.text;
            String namaProduk = _namaProdukTextboxController.text;
            int harga = int.parse(_hargaProdukTextboxController.text);
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => ProdukDetail(
                  kodeProduk: kodeProduk,
                  namaProduk: namaProduk,
                  harga: harga,
                ),
              ),
            );
          },
          child: const Text('Simpan'),
        );
      }
}
