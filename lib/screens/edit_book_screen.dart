import 'package:flutter/material.dart';
import '../models/book.dart';
import '../services/api_service.dart';

class EditBookScreen extends StatefulWidget {
  final Book book;

  EditBookScreen({required this.book});

  @override
  _EditBookScreenState createState() => _EditBookScreenState();
}

class _EditBookScreenState extends State<EditBookScreen> {
  late TextEditingController title;
  late TextEditingController harga;
  late TextEditingController jumlah;
  late TextEditingController tanggal;
  late TextEditingController volume;
  late TextEditingController penulis;
  late TextEditingController penerbit;

  @override
  void initState() {
    super.initState();

    title = TextEditingController(text: widget.book.judul);
    harga = TextEditingController(text: widget.book.harga.toString());
    jumlah = TextEditingController(text: widget.book.jumlah.toString());
    tanggal = TextEditingController(text: widget.book.tanggalMasuk);
    volume = TextEditingController(text: widget.book.volume.toString());
    penulis = TextEditingController(text: widget.book.penulis);
    penerbit = TextEditingController(text: widget.book.penerbit);
  }

  void updateBook() async {
    var data = {
      "judul": title.text,
      "harga": int.parse(harga.text),
      "jumlah": int.parse(jumlah.text),
      "tanggal_masuk": tanggal.text,
      "volume": int.parse(volume.text),
      "penulis": penulis.text,
      "penerbit": penerbit.text,
    };

    var response = await ApiService.updateBook(widget.book.id, data);

    if (response.statusCode == 200) {
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Gagal mengupdate data")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Edit Inventaris FausdtMart")),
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
            ElevatedButton(onPressed: updateBook, child: Text("Perbarui"))
          ],
        ),
      ),
    );
  }
}
