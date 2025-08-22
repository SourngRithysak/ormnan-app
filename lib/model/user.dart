import 'dart:convert';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:http/http.dart' as http;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:ormnan/main_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class User {
  String id;
  String name;
  String email;
  User({required this.id, required this.name, required this.email});
  static Future<void> addUserPre({
    required String id,
    required String name,
    required String email,
  }) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('id', id);
    pref.setString('name', name);
    pref.setString('email', email);
  }

  static Future<void> removeUserPre() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.clear();
  }
}

Future<User?> login(String name, String password) async {
  final url = Uri.parse("http://127.0.0.1:8000/api/login");
  final response = await http.post(
    url,
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({'name': name, 'password': password}),
  );
  var data = jsonDecode(response.body);
  if (data["message"] == "success") {
    User.addUserPre(
      id: data['data']['user_id'],
      name: data['data']['name'],
      email: data['data']['email'],
    );
    return User(
      id: data['data']['user_id'],
      name: data['data']['name'],
      email: data['data']['email'],
    );
  } else {
    return null;
  }
}

Future<User?> register(String name, String email, String password) async {
  final url = Uri.parse("http://127.0.0.1:8000/api/register");
  final response = await http.post(
    url,
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({'name': name, 'email': email, 'password': password}),
  );
  var data = jsonDecode(response.body);
  if (data["message"] == "success") {
    User.addUserPre(
      id: data['data']['user_id'],
      name: data['data']['name'],
      email: data['data']['email'],
    );
    return User(
      id: data['data']['user_id'],
      name: data['data']['name'],
      email: data['data']['email'],
    );
  } else {
    return null;
  }
}

Future<void> loginWithMail({
  required String email,
  required String password,
}) async {
  try {
    UserCredential userCredential = await FirebaseAuth.instance
        .signInWithEmailAndPassword(email: email, password: password);
    final firebaseUser = userCredential.user;
    User.addUserPre(
      id: firebaseUser!.uid,
      name: firebaseUser.email!.split("@")[0],
      email: firebaseUser.email!,
    );
    Get.off(() => MainScreen());
  } on FirebaseAuthException catch (e) {
    print('FirebaseAuthException: ${e}');
    if (e.code == "invalid-email") {
      Get.snackbar("Message", "Please use valid Email");
    } else if (e.code == "unknown-error") {
      Get.snackbar("Message", "Please try again!");
    }
  } catch (e) {
    print('Error during login: $e');
  }
}

Future<void> signUpWithMail({
  required String email,
  required String password,
}) async {
  try {
    UserCredential userCredential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: password);
    final firebaseUser = userCredential.user;
    User.addUserPre(
      id: firebaseUser!.uid,
      name: firebaseUser.email!.split("@")[0],
      email: firebaseUser.email!,
    );
    Get.off(() => MainScreen());
  } on FirebaseAuthException catch (e) {
    print('FirebaseAuthException: ${e}');
    if (e.code == "email-already-in-use") {
      Get.snackbar(
        "Message",
        "This email address is already in use by another account",
      );
    }
  } catch (e) {
    print('Error during login: $e');
  }
}

Future<void> resetPassword({required String email}) async {
  await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
  Get.snackbar("Message", "Password reset email sent");
}

// Future<bool> google() async {
//   try {
//     final user = await GoogleSignIn().signIn();
//     if (user == null) {
//       return false;
//     }
//
//     final userAuth = await user.authentication;
//
//     final credential = GoogleAuthProvider.credential(
//       idToken: userAuth.idToken,
//       accessToken: userAuth.accessToken,
//     );
//
//     await FirebaseAuth.instance.signInWithCredential(credential);
//
//     return FirebaseAuth.instance.currentUser != null;
//   } catch (e) {
//     print("Google Sign-In error: $e");
//     return false;
//   }
// }
