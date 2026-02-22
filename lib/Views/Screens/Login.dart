import 'package:a7a_shops/Views/CustomWidgets/Custom_Button.dart';
import 'package:a7a_shops/Views/CustomWidgets/Custom_TextFormField.dart';
import 'package:a7a_shops/Views/Screens/HomeScreen.dart';
import 'package:a7a_shops/Views/Screens/SignUpScreen.dart';
import 'package:flutter/material.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Login',
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: SingleChildScrollView(
          child: Form(
            key: formkey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 100,
                  child: Icon(
                    color: Colors.purple,
                    size: 80,
                    Icons.airline_seat_flat_angled_rounded,
                  ),
                ),
                SizedBox(height: 24),
                CustomTextformfield(
                  text: 'Email',
                  icon: Icon(Icons.email_outlined),
                  isPass: false,
                ),
                SizedBox(height: 24),
                CustomTextformfield(
                  text: 'Password',
                  icon: Icon(Icons.lock_clock_outlined),
                  isPass: true,
                  
                ),
                SizedBox(height: 24),
                CustomButton(
                  text: 'Login',
                  onPressed: () {
                    if (formkey.currentState!.validate()) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => Homescreen()),
                      );
                    }
                  },
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't Have an Acount? ",
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Signupscreen(),
                          ),
                        );
                      },
                      child: Text(
                        'Sign Up',
                        style: TextStyle(color: Colors.black, fontSize: 14),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
