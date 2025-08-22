import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ormnan/login_screen.dart';
import 'package:ormnan/model/setting.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  String lang = 'en';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Text(
              "Choose your language",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
            ),
            Text(
              "Select your preferred language to use \n Ormnan App",
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 30),
            _languageButton(
              image: Image.asset(width: 30, "assets/images/Cambodia_flag.jpg"),
              text: "ខ្មែរ",
              key: "kh",
              function: () {
                setState(() {
                  lang = 'kh';
                });
                Get.updateLocale(Locale('kh'));
              },
            ),
            _languageButton(
              image: Image.asset(width: 30, "assets/images/UK_flag.jpg"),
              text: "English",
              key: 'en',
              function: () {
                setState(() {
                  lang = 'en';
                });
                Get.updateLocale(Locale('en'));
              },
            ),
            _languageButton(
              image: Image.asset(width: 30, "assets/images/Chinese_flag.jpg"),
              text: "中文",
              key: 'ch',
              function: () {
                setState(() {
                  lang = 'ch';
                });
                Get.updateLocale(Locale('ch'));
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 30),
        child: GestureDetector(
          onTap: () {
            Get.off(()=>LoginScreen());
            Setting.addlanguagePref(lang: lang);
          },
          child: Container(
            height: 45,
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 230, 93, 95),
              borderRadius: BorderRadius.circular(5),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Continue",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: Colors.white,
                  ),
                ),
                Icon(Icons.arrow_forward, color: Colors.white),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _languageButton({
    required Image image,
    required String text,
    required VoidCallback function,
    required String key,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: GestureDetector(
        onTap: function,
        child: Container(
          height: 45,
          padding: EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            border: Border.all(
              width: 2,
              color:
                  key == lang ? Color.fromARGB(255, 230, 93, 95) : Colors.grey,
            ),
            borderRadius: BorderRadius.circular(5),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  image,
                  SizedBox(width: 15),
                  Text(
                    text,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                ],
              ),
              Radio(
                value: key,
                groupValue: lang,
                activeColor: Color.fromARGB(255, 230, 93, 95),
                onChanged: (value) {
                  setState(() {
                    lang = value!;
                  });
                  Get.updateLocale(Locale(value!));
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
