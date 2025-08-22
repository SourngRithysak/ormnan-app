import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:get/get.dart';
import 'package:ormnan/component/form_field.dart';
import 'package:ormnan/forgotPassword_screen.dart';
import 'package:ormnan/main_screen.dart';
import 'package:ormnan/model/user.dart';
import 'package:ormnan/services/google_services.dart';
import 'package:ormnan/signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>{

  final _key = GlobalKey<FormState>();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();

  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          InkWell(
            onTap: () => Get.off(() => MainScreen()),
            child: Text("skip".tr),
          ),
          SizedBox(width: 20),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "login".tr,
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 15),
            Form(
              key: _key,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Custom_TextFormField(
                    hintText: "email".tr,
                    controller: email,
                    prefixIcon: Icon(Icons.email),
                    isMail: true,
                  ),
                  SizedBox(height: 15),
                  Password_FormField(
                    hintText: "password".tr,
                    controller: password,
                    prefixIcon: Icon(Icons.lock),
                    validateLength: 6,
                  ),
                  TextButton(
                    onPressed: () {
                      Get.to(() => ForgotPasswordScreen());
                    },
                    child: Text("forgot_password".tr),
                  ),
                  SizedBox(height: 15),
                  Center(
                    child: ElevatedButton(
                      onPressed: () {
                        if (_key.currentState!.validate()) {
                          loginWithMail(
                            email: email.text,
                            password: password.text,
                          );
                        } else {
                          Get.snackbar("Message", "Please Try Again!");
                        }
                      },
                      child: Text("login".tr),
                    ),
                  ),
                  SizedBox(height: 15),
                  Center(
                    child: Text(
                      'or'.tr,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        onPressed: (){
                          GoogleService.instance.signInWithGoogle();
                        },
                        icon: Image.asset("assets/images/google.webp", width: 30,),
                      ),
                      SizedBox(width: 15),
                      IconButton(
                        onPressed: () {
                          _signInWithFacebook();
                        },
                        icon: Image.asset("assets/images/facebook.webp", width: 30,),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(bottom: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('dont_have_account'.tr),
            TextButton(
              onPressed: () {
                Get.off(() => SignupScreen());
              },
              child: Text("signup".tr),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _signInWithFacebook() async {
    try{
      LoginResult result = await FacebookAuth.instance.login();
      if (result.status == LoginStatus.success){
        print("Token : ${result.accessToken?.tokenString}");
        // Create OAuthCredential
        OAuthCredential credential = FacebookAuthProvider.credential(
          result.accessToken!.tokenString,
        );
        //   Sign in with credential
        await FirebaseAuth.instance.signInWithCredential(credential);
        //   Remove all screen
        Get.offAll(MainScreen());
      }else if(result.status == LoginStatus.cancelled){
        print("Cancelled");
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Cancelled")));
      }else if(result.status == LoginStatus.failed){
        print("Error");
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error")));
      }
    }catch (e) {
      print("Error: $e");
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error")));
    }
  }
}
//