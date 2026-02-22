import 'package:a7a_shops/Views/CustomWidgets/Custom_card.dart';
import 'package:flutter/material.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home Screen'), centerTitle: true),
      body: GridView.builder(
        itemCount: 7
        ,
        gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
       childAspectRatio: 1,
       ) , itemBuilder: (context,index){
        return Custom_card();
      })
    );
  }
}
