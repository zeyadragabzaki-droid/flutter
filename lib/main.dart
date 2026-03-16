import 'package:flutter/material.dart';
import 'package:task_2_flutter/screens/homePage_screen.dart';

void main(List<String> args) {
  runApp(app_2());
}

class app_2 extends StatelessWidget {
  const app_2({Key? key}) : super(key: key);

  VoidCallback? get onPressed => null;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: homePageScreen(onTap: () {  },),
    );
  }
}
