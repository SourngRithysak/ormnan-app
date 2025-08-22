import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ormnan/language/translation.dart';
import 'package:ormnan/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'firebase_options.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
      options:DefaultFirebaseOptions.currentPlatform
  );
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {

  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String? lang;
  bool? isDark;
  @override
  void initState() {
    super.initState();
    getSettingPref();
  }

  void getSettingPref() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    setState(() {
      lang = pref.getString("language");
      isDark = pref.getBool("isDark");
    });
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData lightTheme = ThemeData(
      brightness: Brightness.light,
      cardColor: Colors.white,
      colorScheme: ColorScheme.light(
        surface: Color.fromARGB(255, 242, 233, 224),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black45,
      ),
    );
    final ThemeData darkTheme = ThemeData(
      cardColor: const Color.fromARGB(255, 56, 56, 56),
      brightness: Brightness.dark,
      colorScheme: ColorScheme.dark(surface: Colors.black),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
      ),
    );
    return GetMaterialApp(
      home: SplashScreen(),
      debugShowCheckedModeBanner: false,
      darkTheme: darkTheme,
      theme: lightTheme,
      themeMode:
          isDark == null
              ? ThemeMode.light
              : (isDark! ? ThemeMode.dark : ThemeMode.light),
      translations: Translation(),
      locale: lang==null? Locale("en"): Locale(lang!),
    );
  }
}
