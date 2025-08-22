import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ormnan/component/form_field.dart';
import 'package:ormnan/login_screen.dart';
import 'package:ormnan/main_screen.dart';
import 'package:ormnan/model/user.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final _key = GlobalKey<FormState>();
    // TextEditingController username = TextEditingController();
    TextEditingController email = TextEditingController();
    TextEditingController password = TextEditingController();
    TextEditingController confirmPassword = TextEditingController();
    return Scaffold(
      appBar: AppBar(
        actions: [
          InkWell(onTap: () => Get.off(()=>MainScreen()), child: Text("skip".tr)),
          SizedBox(width: 20),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "signup".tr,
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 15),
            Form(
              key: _key,
              child: Column(
                children: [
                  // Custom_TextFormField(
                  //   hintText: "Username",
                  //   controller: username,
                  //   prefixIcon: Icon(Icons.person),
                  // ),
                  // SizedBox(height: 15),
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
                  SizedBox(height: 15),
                  Password_FormField(
                    hintText: "confirm_password".tr,
                    controller: confirmPassword,
                    prefixIcon: Icon(Icons.lock),
                    validateLength: 6,
                  ),
                  SizedBox(height: 15),
                  ElevatedButton(
                    onPressed: () {
                      if (_key.currentState!.validate()) {
                        if (password.text == confirmPassword.text) {
                          signUpWithMail(email: email.text, password: password.text);
                        } else {
                          Get.snackbar("Message", "Password doesn`t match!");
                        }
                      } else {
                        Get.snackbar("Message", "Please Try Again!");
                      }
                    },
                    child: Text("signup".tr),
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
            Text('already_have_account'.tr),
            TextButton(
              onPressed: () {
                Get.off(()=>LoginScreen());
              },
              child: Text("login".tr),
            ),
          ],
        ),
      ),
    );
  }
}
