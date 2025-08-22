import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String? username;
  String? mail;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getUserPre();
  }

  void getUserPre() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    String? name = pref.getString('name');
    String? email = pref.getString('email');
    setState(() {
      username = name!;
      mail = email!;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "profile".tr,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(width: 3),
            ),
            child: Icon(Icons.person_2_outlined, size: 70),
          ),
          Text(
            username!,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
          ),
          Text(mail!),
        ],
      ),
    );
  }
}
