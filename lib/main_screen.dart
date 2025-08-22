import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ormnan/app/download_screen.dart';
import 'package:ormnan/app/favorite_screen.dart';
import 'package:ormnan/app/home_screen.dart';
import 'package:ormnan/app/profile_screen.dart';
import 'package:ormnan/app/setting_screen.dart';
import 'package:ormnan/login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentScreen = 0;

  List<Widget> screen = [
    HomeScreen(),
    FavoriteScreen(),
    DownloadScreen(),
    SettingScreen(),
  ];

  String? fullname;

  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  void initState() {
    super.initState();
    _currentUser();
  }

  Future<void> _currentUser() async {
    final currentUser = _auth.currentUser;
    setState(() {
      final email = currentUser?.email;
      fullname = email != null ? email.split("@")[0] : "Guest";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: GestureDetector(
          onTap: () {

          },
          child: Row(
            children: [
              CircleAvatar(child: Icon(Icons.person)),
              SizedBox(width: 10),
              Text(
                "${"hello".tr}, " + "$fullname",
                style: TextStyle(fontSize: 20, fontFamily: 'Kantumruy_Pro', fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
        actions: [Icon(Icons.notifications), SizedBox(width: 15)],
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: EdgeInsets.all(8),
          child: screen[currentScreen],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        showUnselectedLabels: true,
        currentIndex: currentScreen,
        onTap: (value) {
          setState(() {
            currentScreen = value;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view_rounded),
            label: "home".tr,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "favorite".tr,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.download),
            label: "download".tr,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "setting".tr,
          ),
        ],
      ),
    );
  }
}
