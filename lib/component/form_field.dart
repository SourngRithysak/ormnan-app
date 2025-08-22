import 'package:flutter/material.dart';

class Custom_TextFormField extends StatefulWidget {
  Custom_TextFormField({
    super.key,
    required this.hintText,
    this.controller,
    this.prefixIcon,
    this.validateLength = 1,
    this.isMail = false,
  });
  String hintText;
  TextEditingController? controller;
  Icon? prefixIcon;
  int? validateLength;
  bool? isMail;

  @override
  State<Custom_TextFormField> createState() => _Custom_TextFormFieldState();
}

class _Custom_TextFormFieldState extends State<Custom_TextFormField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (value) {
        if (value == null || value.length == 0) {
          return "${widget.hintText} can not be null";
        }
        if (value.length < widget.validateLength!) {
          return "${widget.hintText} must be more than ${widget.validateLength} charactors";
        }
        if (widget.isMail!) {
          if (!value.contains("@gmail.com")) {
            return "Please input valid Email";
          }
        }
        return null;
      },
      controller: widget.controller,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        hintText: widget.hintText,
        prefixIcon: widget.prefixIcon,
      ),
    );
  }
}

class Password_FormField extends StatefulWidget {
  Password_FormField({
    super.key,
    required this.hintText,
    this.controller,
    this.prefixIcon,
    this.validateLength = 1,
  });
  String hintText;
  TextEditingController? controller;
  Icon? prefixIcon;
  int? validateLength;

  @override
  State<Password_FormField> createState() => _Password_FormFieldState();
}

class _Password_FormFieldState extends State<Password_FormField> {
  bool hide = true;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (value) {
        if (value == null || value.length == 0) {
          return "${widget.hintText} can not be null";
        }
        if (value.length < widget.validateLength!) {
          return "${widget.hintText} must be more than ${widget.validateLength} charactors";
        }
        return null;
      },
      obscureText: hide,
      controller: widget.controller,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        hintText: widget.hintText,
        prefixIcon: widget.prefixIcon,
        suffixIcon: IconButton(
          onPressed: () {
            setState(() {
              hide = !hide;
            });
          },
          icon: hide ? Icon(Icons.visibility_off) : Icon(Icons.visibility),
        ),
      ),
    );
  }
}
