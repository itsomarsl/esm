import 'package:flutter/material.dart';

class CustomTextformfield extends StatefulWidget {
  const CustomTextformfield({
    super.key,
    required this.text,
    required this.icon,
    required this.isPass,
  });
  final String text;
  final Icon icon;
  final bool isPass;
  @override
  State<CustomTextformfield> createState() => _CustomTextformfieldState();
}

class _CustomTextformfieldState extends State<CustomTextformfield> {
  bool isVisiple = false;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: widget.isPass ? isVisiple : false,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "you are fucked up!";
        }
        return null;
      },
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        labelText: widget.text,
        suffixIcon: widget.isPass
            ? IconButton(
                onPressed: () {
                  setState(() {
                    isVisiple = !isVisiple;
                  });
                },
                icon: Icon(Icons.visibility_outlined),
              )
            : null,
        prefixIcon: widget.icon,
      ),
    );
  }
}
