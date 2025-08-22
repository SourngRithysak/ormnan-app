import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:ormnan/account_screen.dart';
import 'package:ormnan/login_screen.dart';
import 'package:ormnan/model/setting.dart';
import 'package:ormnan/model/user.dart';
import 'package:ormnan/services/google_services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  bool isDark = Get.isDarkMode;
  String lang = Get.locale!.languageCode;
  
  String _fullName = "Guest";
  
  final FirebaseAuth _auth = FirebaseAuth.instance;
  
  bool _isLogin = false;
  
  @override
  void initState() {
    super.initState();
    _loadUser();
  }
  
  Future<void> _loadUser() async {
    final user = _auth.currentUser!;
    setState(() {
      _fullName = user.email!.split("@")[0];
      _isLogin = user.email!.isNotEmpty;
    });
  }

  // Future<void> _navigationToAccountScreen() async {
  //   bool isGoogleSignIn = await GoogleService.instance.isGoogleSignIn();
  //   if(isGoogleSignIn){
  //     Get.to(AccountScreen());
  //   }else{
  //     Get.off(LoginScreen());
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "setting".tr,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
        ),

        _customCard(
          first: Text("darkMode".tr),
          second: Switch(
            value: isDark,
            onChanged: (value) {
              setState(() {
                isDark = value;
                Setting.addThemePref(isDark: value);
              });
              isDark
                  ? Get.changeThemeMode(ThemeMode.dark)
                  : Get.changeThemeMode(ThemeMode.light);
            },
          ),
        ),
        _customCard(
          first: Text("language".tr),
          second: DropdownButton(
            value: lang,
            items: [
              DropdownMenuItem(
                value: 'kh',
                child: Row(
                  children: [
                    Image.asset("assets/images/Cambodia_flag.jpg", height: 30),
                    SizedBox(width: 10),
                    Text("ខ្មែរ"),
                  ],
                ),
              ),
              DropdownMenuItem(
                value: 'en',
                child: Row(
                  children: [
                    Image.asset("assets/images/UK_flag.jpg", height: 30),
                    SizedBox(width: 10),
                    Text("English"),
                  ],
                ),
              ),
              DropdownMenuItem(
                value: 'ch',
                child: Row(
                  children: [
                    Image.asset("assets/images/Chinese_flag.jpg", height: 30),
                    SizedBox(width: 10),
                    Text("中文"),
                  ],
                ),
              ),
            ],
            onChanged: (val) {
              setState(() {
                lang = val!;
              });
              if (lang == "en") {
                Get.updateLocale(Locale('en'));
                Setting.addlanguagePref(lang: "en");
              } else if (lang == "kh") {
                Get.updateLocale(Locale('kh'));
                Setting.addlanguagePref(lang: "kh");
              } else {
                Get.updateLocale(Locale('ch'));
                Setting.addlanguagePref(lang: "ch");
              }
            },
          ),
        ),
        Divider(),
        ListTile(
          title: Text("profile".tr, style: TextStyle(fontFamily: 'Kantumruy_Pro')),
          subtitle: Text(_fullName),
          trailing: Icon(Icons.arrow_forward_ios_outlined),
          onTap: () {
            _validateCurrentUser();
          },
        ),
        Divider(),
        _isLogin ? _logoutButton : Container()
      ],
    );
  }

  Widget get _logoutButton {
    return Padding(
      padding: EdgeInsets.only(left: 10, right: 10),
      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        height: 50,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6))
          ),
          onPressed: () {
            _logout();
          },
          child: Text(
            "Logout",
            style: TextStyle(
                fontFamily: 'Kantumruy_Pro',
                fontSize: 20,
                fontWeight: FontWeight.normal,
                color: Colors.white
            ),
          ),
        ),
      ),
    );
  }
  
  Future<void> _validateCurrentUser() async {
    try{
      if(_isLogin){
        Get.to(AccountScreen());
      }else{
        Get.off(LoginScreen());
      }
    }catch (error){
      print("Error: $error");
    }
  }

  Future<void> _logout() async {
    try{
      await _auth.signOut();
      await FacebookAuth.instance.logOut();
      GoogleService.instance.signOutFromGoogle();

      Get.off(LoginScreen());
    }catch (error){
      print("Error: $error");
    }
  }

  Widget _customCard({Widget? first, Widget? second}) {
    return Container(
      width: double.infinity,
      height: 50,
      margin: EdgeInsets.only(bottom: 2),
      decoration: BoxDecoration(color: Theme.of(context).cardColor),
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [first!, second!],
      ),
    );
  }
}
