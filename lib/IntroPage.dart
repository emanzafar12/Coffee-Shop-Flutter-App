// ignore_for_file: sort_child_properties_last, unused_import, file_names
import 'package:coffeeshop/widgets.dart/LightText.dart';
import 'package:coffeeshop/widgets.dart/BoldText.dart';
import 'package:flutter/material.dart';
import 'package:coffeeshop/HomePage.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          //image
          Center(
            child: Image.asset('assets/logo1.png', height: 400, width: 280),
          ),
          SizedBox(height: 0),

          //container that leads to the home page
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HomePage()),
              );
            },
            child: Container(
              width: 300,
              height: 70,
              child: Center(
                child: BoldText(text: "Home Page", color: Colors.black),
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
