import 'package:flutter/material.dart';
import 'package:ormnan/component/form_field.dart';
import 'package:ormnan/model/user.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController mail = TextEditingController();
    final _formKey = GlobalKey<FormState>();
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Text(
              "Reset Password",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
            ),
            SizedBox(height: 10),
            Text(
              "Enter your email address and we will send\n you a link to reset your password.",
              style: TextStyle(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 15),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  Custom_TextFormField(
                    hintText: "Email address",
                    prefixIcon: Icon(Icons.mail),
                    isMail: true,
                    controller: mail,
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if(_formKey.currentState!.validate()){
                        resetPassword(email: mail.text);
                      }
                    },
                    child: Text("Reset Password"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
