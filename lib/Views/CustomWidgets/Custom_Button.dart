import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key, required this.text, required this.onPressed});
  final String text;
  final void Function() onPressed;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: 100, vertical: 20),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      onPressed:onPressed ,
      child: Text(text),
    );
  }
}
