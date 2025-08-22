import 'dart:convert';

import 'package:http/http.dart' as http;

class Book {
  int? id;
  String? title;
  String? image;
  String? author;
  String? language;
  String? description;
  Book({this.id, this.title, this.image, this.author,this.language, this.description});
  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['book_id'],
      title: json['title'],
      image: json['cover_image'],
      author: json['author'],
      language: json['language'],
      description: json['description'],
    );
  }
}

Future<List<Book>> popularBook() async {
  final url = Uri.parse("http://127.0.0.1:8000/api/book/popular");
  final response = await http.get(url);
  var data = jsonDecode(response.body);
  if (data["message"] == "success") {
    List<dynamic> bookJson = data["data"];
    return bookJson.map((json) => Book.fromJson(json)).toList();
  } else {
    return [];
  }
}

Future<List<Book>> newBook() async {
  final url = Uri.parse("http://127.0.0.1:8000/api/book/new");
  final response = await http.get(url);
  var data = jsonDecode(response.body);
  if (data["message"] == "success") {
    List<dynamic> bookJson = data["data"];
    return bookJson.map((json) => Book.fromJson(json)).toList();
  } else {
    return [];
  }
}

Future<Book> bookDetail(int id) async {
  final url = Uri.parse("http://127.0.0.1:8000/api/book/$id");
  final response = await http.get(url);
  var data = jsonDecode(response.body);
  if (data["message"] == "success") {
    return Book.fromJson(data['data']);
  } else {
    throw Exception('HTTP error: ${response.statusCode}');
  }
}

Future<List<Book>> relatedBook(int id) async {
  final url = Uri.parse("http://127.0.0.1:8000/api/book/related/$id");
  final response = await http.get(url);
  var data = jsonDecode(response.body);
  if (data["message"] == "success") {
     List<dynamic> bookJson = data["data"];
    return bookJson.map((json) => Book.fromJson(json)).toList();
  } else {
    throw Exception('HTTP error: ${response.statusCode}');
  }
}

Future<List<Book>> searchBook(String search) async {
  final url = Uri.parse("http://127.0.0.1:8000/api/book/search/$search");
  final response = await http.get(url);
  var data = jsonDecode(response.body);
  if (data["message"] == "success") {
    List<dynamic> bookJson = data["data"];
    return bookJson.map((json) => Book.fromJson(json)).toList();
  } else {
    throw Exception('HTTP error: ${response.statusCode}');
  }
}

Future<List<Book>> filterBook(int id) async {
  final url = Uri.parse("http://127.0.0.1:8000/api/filter/$id");
  final response = await http.get(url);
  var data = jsonDecode(response.body);
  if (data["message"] == "success") {
    List<dynamic> bookJson = data["data"];
    return bookJson.map((json) => Book.fromJson(json)).toList();
  } else {
    throw Exception('HTTP error: ${response.statusCode}');
  }
}

Future<void> increaseView(int id) async{
  final url = Uri.parse("http://127.0.0.1:8000/api/book/increaseView/$id");
  await http.get(url);
}