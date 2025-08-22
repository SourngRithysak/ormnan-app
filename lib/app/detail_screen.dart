import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ormnan/component/book.dart';
import 'package:ormnan/model/book.dart';

class BookDetail extends StatelessWidget {
  BookDetail({super.key, required this.book});
  Book book;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          book.title.toString(),
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: Icon(Icons.favorite),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            Row(
              children: [
                customBook(
                  frameColor: "blue",
                  img: "http://127.0.0.1:8000/images/${book.image}",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
