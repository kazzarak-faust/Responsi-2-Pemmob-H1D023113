import 'dart:convert';
import 'package:flutter/material.dart';
import '../models/book.dart';
import '../services/api_service.dart';
import 'add_book_screen.dart';
import 'edit_book_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Book> books = [];

  Future<void> fetchBooks() async {
    var response = await ApiService.getBooks();

    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      setState(() {
        books = data.map((e) => Book.fromJson(e)).toList();
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchBooks();
  }

  void deleteBook(int id) async {
    var response = await ApiService.deleteBook(id);
    if (response.statusCode == 200) {
      fetchBooks();
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Data dihapus")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Inventaris Buku FaustMart"),
      ),
      body: RefreshIndicator(
        onRefresh: fetchBooks,
        child: ListView.builder(
          itemCount: books.length,
          itemBuilder: (context, index) {
            var b = books[index];

            return Card(
              margin: EdgeInsets.all(10),
              elevation: 3,
              child: ListTile(
                title: Text(b.judul),
                subtitle: Text("Penulis: ${b.penulis}\nPenerbit: ${b.penerbit}"),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: Icon(Icons.edit, color: Colors.brown),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => EditBookScreen(book: b),
                          ),
                        ).then((value) => fetchBooks());
                      },
                    ),
                    IconButton(
                      icon: Icon(Icons.delete, color: Colors.red),
                      onPressed: () => deleteBook(b.id),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.brown,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddBookScreen()),
          ).then((value) => fetchBooks());
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
