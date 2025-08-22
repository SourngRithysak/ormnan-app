import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ormnan/language_screen.dart';
import 'package:ormnan/main_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      getUserPre();
    });
  }

  void getUserPre() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    String? name = pref.getString('name');
    if (name == null) {
      Get.off(()=>LanguageScreen());
    } else {
      Get.off(()=>MainScreen());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Image.asset(width: 150, "assets/images/Ormnan.png")),
    );
  }
}
