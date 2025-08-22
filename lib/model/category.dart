import 'dart:convert';

import 'package:http/http.dart' as http;

class Category {
  int? id;
  String? english;
  String? khmer;
  String? image;
  Category({this.id, this.english,this.khmer, this.image});
  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(id: json['category_id'], english: json['category_en'],khmer: json['category_kh'], image: json['image']);
  }
}

Future<List<Category>> fetchCategory() async {
  final url = Uri.parse("http://127.0.0.1:8000/api/category");
  final response = await http.get(url);
  var data = jsonDecode(response.body);
  if (data["message"] == "success") {
     List<dynamic> categoriesJson = data["data"];
    return categoriesJson.map((json) => Category.fromJson(json)).toList();
  } else {
    return [];
  }
}
