import 'package:flutter/material.dart';
import 'package:my_first_app/MyApp/login_screen.dart';
import 'package:my_first_app/pages/hotel.dart';
import 'package:my_first_app/pages/hotelee.dart';
import 'package:my_first_app/pages/ma.dart';
import 'package:my_first_app/pages/myproduct.dart';
import 'package:my_first_app/pages/place_page.dart';
import 'package:my_first_app/pages/taplam.dart';
import 'package:my_first_app/pages/thulam.dart';

void main() {
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //home: Htel(),
      //home: booking(),
      //home: ji(),
      //home: Myproduct(),
      //home: kiki(),
      //home: Login(),
      //home: MyWidget(),
      //home: MyApp(),
      home: LoginScreen(),
    );
    
  }
}