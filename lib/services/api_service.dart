import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://10.0.2.2:8000/api";

  // register
  static Future<http.Response> register(String name, String email, String password) {
    return http.post(
      Uri.parse("$baseUrl/register"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "name": name,
        "email": email,
        "password": password
      }),
    );
  }

  // login
  static Future<http.Response> login(String email, String password) {
    return http.post(
      Uri.parse("$baseUrl/login"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "email": email,
        "password": password
      }),
    );
  }

  // get books
  static Future<http.Response> getBooks() {
    return http.get(
      Uri.parse("$baseUrl/books"),
      headers: {"Content-Type": "application/json"},
    );
  }

  // create book
  static Future<http.Response> addBook(Map<String, dynamic> data) {
    return http.post(
      Uri.parse("$baseUrl/books"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(data),
    );
  }

  // update book
  static Future<http.Response> updateBook(int id, Map<String, dynamic> data) {
    return http.put(
      Uri.parse("$baseUrl/books/$id"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(data),
    );
  }

  // delete book
  static Future<http.Response> deleteBook(int id) {
    return http.delete(
      Uri.parse("$baseUrl/books/$id"),
      headers: {"Content-Type": "application/json"},
    );
  }
}
