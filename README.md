# Responsi 2 Mobile Paket 3
Nama:Muhammad Fadhel Fausta  
NIM: H1D023113  
Shift : F  
Shift KRS : E

# Deskripsi Proyek  
Aplikasi ini menyediakan fitur:  
-Register User  
-Login User  
-Melihat daftar buku  
-Menambah buku  
-Mengedit buku  
-Menghapus buku  

Flutter berkomunikasi dengan backend melalui HTTP REST API dengan format JSON.  

# Video Demo


https://github.com/user-attachments/assets/32b40612-8ab7-4f8e-8e6f-527946492d54



# Spesifikasi API  
1. API REGISTER  
Nama API : Register User  
URL : POST /api/register  
Method :POST 
 
Contoh JSON   
{  
  "name": "Fadhel",  
  "email": "admin@mail.com",  
  "password": "123456"  
}  
  
Response (Success)  
{  
  "status": "success",  
  "message": "Registrasi berhasil",  
  "data": {  
    "id": 1,  
    "name": "Fadhel",  
    "email": "admin@mail.com"  
  }  
}  

Response (Error)  
{  
  "status": "error",  
  "message": "Email sudah digunakan"  
}  
  
2. API LOGIN  
Nama API : Login User  
URL : POST /api/login  
Method : POST  
  
Contoh JSON  
{  
  "email": "admin@mail.com",  
  "password": "123456"  
}  
  
Response (Success)  
{  
  "status": "success",  
  "message": "Login berhasil",  
  "data": {  
    "id": 1,  
    "name": "Fadhel",  
    "email": "admin@mail.com"  
  }  
}  
  
Response (Error)  
{  
  "status": "error",  
  "message": "Email atau password salah"  
}  
  
3 API GET BUKU  
Nama API : Menampilkan semua data buku  
URL : GET /api/books  
Method : GET  
  
Response (Success)  
[  
  {  
    "id": 1,  
    "judul": "Buku A",  
    "harga": 50000,  
    "jumlah": 10,  
    "tanggal_masuk": "2025-01-01",  
    "volume": 1,  
    "penulis": "Penulis X",  
    "penerbit": "Penerbit Y"  
  }  
]  

4. API TAMBAH BUKU  
Nama API : Menambah data buku baru  
URL : POST /api/books  
Method : POST  
  
Contoh JSON  
{  
  "judul": "Buku Baru",  
  "harga": 60000,  
  "jumlah": 5,  
  "tanggal_masuk": "2025-01-01",  
  "volume": 2,  
  "penulis": "Penulis Baru",  
  "penerbit": "Penerbit Baru"  
}  
  
Response (Success)  
{  
  "status": "success",  
  "message": "Data buku berhasil ditambahkan",  
  "data": { ... }  
}  
  
5. API UPDATE BUKU  
Nama API : Mengubah data buku  
URL : PUT /api/books/{id}  
Method : PUT  
  
Response (Success)  
{  
  "status": "success",  
  "message": "Data buku berhasil diupdate",  
  "data": { ... }  
}  
  
6. API DELETE BUKU   
Nama API : Menghapus buku berdasarkan ID  
URL : DELETE /api/books/{id}  
Method : DELETE  
  
Response (Success)   
{  
  "status": "success",  
  "message": "Data buku berhasil dihapus"  
}  

# Penjelasan Kode    
  
# ApiService.dart  
# getBooks() – Mengambil Semua Buku  
static Future<List<dynamic>> getBooks() async {  
  final response = await http.get(Uri.parse("$baseUrl/books"));  
  return jsonDecode(response.body);  
}  
  

Penjelasan fungsi:  
-http.get()  
Mengirim permintaan GET ke Laravel endpoint /api/books.  
-Uri.parse()  
Mengubah string menjadi URL yang valid.   
-response.body  
Berisi data JSON yang dikirim dari Laravel.  
-jsonDecode()  
Mengubah JSON string menjadi List/Dynamic object di Flutter.  
-Fungsi mengembalikan list berisi semua buku untuk ditampilkan pada HomeScreen.  
  
# addBook() – Menambah Buku Baru  
static Future<http.Response> addBook(Map<String, dynamic> data) {  
  return http.post(  
    Uri.parse("$baseUrl/books"),  
    headers: {"Content-Type": "application/json"},  
    body: jsonEncode(data),  
  );  
}  

Penjelasan fungsi:  
-Mengirim request POST ke /api/books.   
-headers memastikan data dikirim dalam format JSON.  
-jsonEncode(data) mengubah Map menjadi JSON.   
-Data dari form (judul, harga, jumlah, dst) dikirim ke Laravel.  
-Laravel menyimpan buku tersebut ke database.  
  
# updateBook() – Mengubah Data Buku   
static Future<http.Response> updateBook(int id, Map<String, dynamic> data) {  
  return http.put(  
    Uri.parse("$baseUrl/books/$id"),  
    headers: {"Content-Type": "application/json"},  
    body: jsonEncode(data),  
  );  
}  
  
Penjelasan fungsi:  
-Mengirim request PUT ke /api/books/{id}.  
-Mengupdate data buku yang dipilih.  
-Parameter id menentukan buku mana yang diubah.  
  
# deleteBook() – Menghapus Buku  
static Future<http.Response> deleteBook(int id) {  
  return http.delete(Uri.parse("$baseUrl/books/$id"));  
}  
  

Penjelasan fungsi:  
-Mengirim request DELETE ke Laravel.  
-Menghapus buku berdasarkan ID.   
  
# Penjelasan Kode Pada HomeScreen (Menampilkan List Buku)  
# mendefinisikan variabel books  
List books = [];  
  
-Menyimpan data buku yang diambil dari API.  
-Variable ini akan dipakai ListView.builder.  
  
# fetchBooks() – Memanggil API dan Mengupdate UI  
Future<void> fetchBooks() async {  
  final data = await ApiService.getBooks();  
  setState(() {  
    books = data;  
  });  
}  

Penjelasan fungsi:  
-Memanggil API getBooks().  
-Menyimpan data ke variabel books.   
-Memanggil setState() agar UI diperbarui otomatis.  
-ListView kemudian menampilkan data buku terbaru.  
-setState() adalah kunci untuk update tampilan.  
 
# initState() – Memanggil fetchBooks Pertama Kali   
@override  
void initState() {  
  super.initState();  
  fetchBooks();  
}  
  
Penjelasan:  
-Eksekusi otomatis saat halaman pertama kali dibuka.  
-Memastikan data langsung muncul di layar.  
 
# Menampilkan daftar dengan ListView.builder  
ListView.builder(    
  itemCount: books.length,  
  itemBuilder: (context, index) {  
    final item = books[index];  
    return ListTile(  
      title: Text(item['judul']),  
      subtitle: Text("Rp ${item['harga']} • Stok ${item['jumlah']}"),  
      trailing: IconButton(  
        icon: Icon(Icons.delete),  
        onPressed: () => deleteBook(item['id']),  
      ),  
      onTap: () {  
        Navigator.push(...);  
      },   
    );  
  },  
)   
  
  
Penjelasan detail:  
-itemCount: jumlah data buku.  
-itemBuilder: mem-build elemen List satu per satu.   
-ListTile: widget list standar material.  
-title: judul buku.    
-subtitle: harga + jumlah   
-trailing: tombol hapus.  
-onTap: membuka halaman Edit Book.    
   
# Hapus Buku dan Refresh UI  
void deleteBook(int id) async {  
  await ApiService.deleteBook(id);  
  fetchBooks(); // refresh data  
}  
 

Penjelasan:  
-Memanggil API hapus.  
-Memanggil fetchBooks() agar data terbaru muncul.  
-UI langsung ter-update tanpa restart aplikasi.  

# Penjelasan Kode AddBookScreen (Menambahkan Buku)  
# Controller Input  
final judulController = TextEditingController();  
final hargaController = TextEditingController();  
...  

Penjelasan:  
-Menyimpan input dari TextField.   
-Bisa dipanggil menggunakan .text.  

# Fungsi saveBook()  
void saveBook() async {  
  var response = await ApiService.addBook({  
    "judul": judulController.text,  
    "harga": int.parse(hargaController.text),  
    "jumlah": int.parse(jumlahController.text),  
    "tanggal_masuk": tanggalController.text,  
    "volume": int.parse(volumeController.text),  
    "penulis": penulisController.text,  
    "penerbit": penerbitController.text  
  });  

  if (response.statusCode == 200) {  
    Navigator.pop(context);  
  }  
}  


Penjelasan per langkah:  
-Mengambil semua input dari TextField.  
-Mengubah angka menjadi integer dengan int.parse.  
-Mengirim ke API melalui addBook().  
-Jika berhasil (status 200), kembali ke HomeScreen.   
-HomeScreen otomatis refresh menggunakan initState().  

# Penjelasan EditBookScreen (Mengupdate Data Buku)  
# Mengisi TextField Berdasarkan Data Lama  
judulController.text = widget.book['judul'];  

Penjelasan:  
-Saat membuka halaman edit, field otomatis terisi data lama.  
-Memudahkan user dalam mengedit data.  

# updateBook()  
void updateBook() async {  
  var response = await ApiService.updateBook(widget.book['id'], {  
    "judul": judulController.text,  
    ...  
  });  

  if (response.statusCode == 200) {  
    Navigator.pop(context);  
  }  
}  
  

Penjelasan:  
-Mengambil ID buku dari widget.book['id'].  
-Mengirim PUT request ke server.  
-Jika sukses, kembali ke halaman HomeScreen.  

# Penjelasan Halaman Login & Register  
Login Function  
void login() async {  
  var response = await ApiService.login(email, password);  
  if (response.statusCode == 200) {  
    Navigator.pushReplacement(...);  
  }  
}  

Penjelasan:  
-Mengirim email & password ke Laravel .  
-Jika valid, navigasi ke home.  
-Menggunakan pushReplacement supaya tidak kembali ke login.  
 
# Register Function  
void register() async {  
  var response = await ApiService.register(data);  
  if (response.statusCode == 200) {  
    Navigator.pop(context);  
  }  
}  


Penjelasan:  
-Mengirim data user baru.  
-Jika sukses, kembali ke halaman login.  
  
# Penjelasan Navigasi Flutter  
# Navigator.push()  
Digunakan untuk menuju halaman tertentu:    
Navigator.push(  
  context,  
  MaterialPageRoute(builder: (context) => AddBookScreen()),  
);  

# Navigator.pop()  
-Kembali ke halaman sebelumnya setelah aksi.  

-Biasanya dipanggil setelah berhasil POST/PUT.  
