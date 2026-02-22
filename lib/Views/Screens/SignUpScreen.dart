import 'package:a7a_shops/Views/CustomWidgets/Custom_Button.dart';
import 'package:a7a_shops/Views/CustomWidgets/Custom_TextFormField.dart';
import 'package:a7a_shops/Views/Screens/HomeScreen.dart';
import 'package:a7a_shops/Views/Screens/Login.dart';
import 'package:flutter/material.dart';

class Signupscreen extends StatefulWidget {
  const Signupscreen({super.key});

  @override
  State<Signupscreen> createState() => _SignupscreenState();
}

class _SignupscreenState extends State<Signupscreen> {
  final formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Sign Up page',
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
                SizedBox(height: 20),
                CustomTextformfield(
                  text: 'Name',
                  icon: Icon(Icons.person_2_outlined),
                  isPass: false,
                ),
                SizedBox(height: 20),
                CustomTextformfield(
                  text: 'Phone',
                  icon: Icon(Icons.phone_android_outlined),
                  isPass: false,
                ),
                SizedBox(height: 20),
                CustomTextformfield(
                  text: 'Email',
                  icon: Icon(Icons.email_outlined),
                  isPass: false,
                ),
                SizedBox(height: 20),
                CustomTextformfield(
                  text: 'Password',
                  icon: Icon(Icons.lock_clock_outlined),
                  isPass: true,
                  
                ),
                SizedBox(height: 20),
                CustomButton(
                  text: 'Sign Up',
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
                      'Already Have an Acount? ',
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Login()),
                        );
                      },
                      child: Text(
                        'Login',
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
