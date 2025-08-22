import 'package:flutter/material.dart';
import 'package:ormnan/app/detail_screen.dart';
import 'package:ormnan/app/search_screen.dart';
import 'package:ormnan/component/book.dart';
import 'package:ormnan/component/form_field.dart';
import 'package:get/get.dart';
import 'package:ormnan/model/book.dart';
import 'package:ormnan/model/category.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController search = TextEditingController();
    return Column(
      children: [
        // Search bar
        Row(
          children: [
            Expanded(
              flex: 5,
              child: Custom_TextFormField(
                hintText: "${'search'.tr}....",
                controller: search,
              ),
            ),
            SizedBox(width: 15),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  if(search.text.isNotEmpty){
                  Get.to(SearchScreen(search: search.text));
                  }
                },
                child: Container(
                  height: 58,
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(child: Icon(Icons.search)),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 17),

        // Category
        SizedBox(
          width: double.infinity,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: FutureBuilder(
              future: fetchCategory(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text("Server Down"));
                } else {
                  List<Category> categories = snapshot.data!;
                  return Row(
                    children:
                        categories.map((value) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 15),
                            child: Column(
                              children: [
                                CircleAvatar(
                                  maxRadius: 25,
                                  child: Image.network(
                                    "http://127.0.0.1:8000/images/${value.image}",
                                  ),
                                ),
                                Text(
                                  Get.locale!.languageCode == "en"
                                      ? "${value.english}"
                                      : (Get.locale!.languageCode == "kh"
                                          ? "${value.khmer}"
                                          : "类别"),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                  );
                }
              },
            ),
          ),
        ),

        _header(
          text: "popular".tr,
          function: () {
            Get.snackbar("Hello", "Blah blah blah");
          },
        ),
        SizedBox(height: 15),
        _popularBook(),
      ],
    );
  }

  Widget _header({required String text, VoidCallback? function}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(text, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
        TextButton(onPressed: function, child: Text("view".tr)),
      ],
    );
  }

  SizedBox _popularBook() {
    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: FutureBuilder(
          future: popularBook(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text("Server Down"));
            } else {
              List<Book> books = snapshot.data!;
              return Row(
                children:
                    books.map((value) {
                      return Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: GestureDetector(
                          onTap: () {
                            increaseView(value.id!);
                            Get.to(BookDetail(book: value));
                          },
                          child: SizedBox(
                            width: 120,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                customBook(
                                  frameColor: "blue",
                                  img:
                                      "http://127.0.0.1:8000/images/${value.image}",
                                ),
                                Text(
                                  "${value.title}",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }).toList(),
              );
            }
          },
        ),
      ),
    );
  }
}
