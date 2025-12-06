import 'package:flutter/material.dart';
import '../services/api_service.dart';

class AddBookScreen extends StatefulWidget {
  @override
  _AddBookScreenState createState() => _AddBookScreenState();
}

class _AddBookScreenState extends State<AddBookScreen> {
  final title = TextEditingController();
  final harga = TextEditingController();
  final jumlah = TextEditingController();
  final tanggal = TextEditingController();
  final volume = TextEditingController();
  final penulis = TextEditingController();
  final penerbit = TextEditingController();

void saveBook() async {
  var data = {
    "judul": title.text,
    "harga": int.parse(harga.text),
    "jumlah": int.parse(jumlah.text),
    "tanggal_masuk": tanggal.text,
    "volume": int.parse(volume.text),
    "penulis": penulis.text,
    "penerbit": penerbit.text,
  };

  var response = await ApiService.addBook(data);

  print("STATUS CODE: ${response.statusCode}");
  print("BODY: ${response.body}");

  if (response.statusCode == 200) {
    Navigator.pop(context);
  } else {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text("Gagal menambah data")));
  }
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Tambah Inventaris FaustMart"),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: ListView(
          children: [
            TextField(controller: title, decoration: InputDecoration(labelText: "Judul")),
            TextField(controller: harga, decoration: InputDecoration(labelText: "Harga"), keyboardType: TextInputType.number),
            TextField(controller: jumlah, decoration: InputDecoration(labelText: "Jumlah"), keyboardType: TextInputType.number),
            TextField(controller: tanggal, decoration: InputDecoration(labelText: "Tanggal Masuk")),
            TextField(controller: volume, decoration: InputDecoration(labelText: "Volume"), keyboardType: TextInputType.number),
            TextField(controller: penulis, decoration: InputDecoration(labelText: "Penulis")),
            TextField(controller: penerbit, decoration: InputDecoration(labelText: "Penerbit")),
            SizedBox(height: 20),
            ElevatedButton(onPressed: saveBook, child: Text("Simpan"))
          ],
        ),
      ),
    );
  }
}
