import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ormnan/app/detail_screen.dart';
import 'package:ormnan/component/form_field.dart';
import 'package:ormnan/model/book.dart';

class SearchScreen extends StatefulWidget {
  SearchScreen({super.key, required this.search});
  String search;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  @override
  Widget build(BuildContext context) {
    TextEditingController newsearch = TextEditingController();
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 242, 233, 224),
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 242, 233, 224),
        title: Text("Search", style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _search(controller: newsearch),
              FutureBuilder(
                future: searchBook(widget.search),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(child: Text("Server Down"));
                  } else {
                    List<Book> searchValue = snapshot.data!;
                    if (searchValue.isEmpty) {
                      return Center(
                        child: Text(
                          "No result found!",
                          style: TextStyle(fontSize: 20),
                        ),
                      );
                    } else {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 10),
                          Text(
                            "${searchValue.length} results found for '${widget.search}'",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                          SizedBox(height: 10),
                          ...searchValue.map((value) {
                            return GestureDetector(
                              onTap: () {
                                increaseView(value.id!);
                                Get.to(BookDetail(book: value));
                              },
                              child: Card(
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    children: [
                                      Image.network(
                                        height: 100,
                                        "http://127.0.0.1:8000/images/${value.image}",
                                      ),
                                      SizedBox(width: 15),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text("Title: ${value.title}"),
                                          Text("Author: Unknown"),
                                          Text("Language: ${value.language}"),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ],
                      );
                    }
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _search({TextEditingController? controller}) {
    return Row(
      children: [
        Expanded(
          child: Custom_TextFormField(
            hintText: "Search",
            controller: controller,
          ),
        ),
        SizedBox(width: 15),
        GestureDetector(
          onTap: () {
            if (controller!.text.isNotEmpty) {
              setState(() {
                widget.search = controller.text;
              });
            }
          },
          child: Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.red,
            ),
            child: Icon(Icons.search, color: Colors.white),
          ),
        ),
      ],
    );
  }
}
