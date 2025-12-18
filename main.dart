import 'package:flutter/material.dart';
import 'package:flutter_nhom3/Exam.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomeScreen());
    // return MaterialApp(
    //   debugShowCheckedModeBanner: false,
    //   title: 'Navigation Demo',
    //   theme: ThemeData(primarySwatch: Colors.blue),
    //   home: const FirstRoute(),
    // );
  }
}
