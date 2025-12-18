import 'package:flutter/material.dart';
import 'dart:math';

class ChangColorApp extends StatefulWidget {
  ChangColorApp({super.key});

  // bài thay đổi màu sắc
  @override
  State<ChangColorApp> createState() => _ChangColorAppState();
}

class _ChangColorAppState extends State<ChangColorApp> {
  Color bgcolor = Colors.green;
  String ten = 'xanh';
  List<String> listString = [
    'xanh',
    'đỏ',
    'hồng',
    'tím',
    'vàng',
    'xanh da trời',
  ];
  List<Color> listColors = [
    Colors.green,
    Colors.red,
    Colors.pink,
    Colors.purple,
    Colors.yellow,
    Colors.blue,
  ];

  void _changeColors() {
    setState(() {
      var random = Random();
      var r = random.nextInt(listColors.length);
      bgcolor = listColors[r];
      ten = listString[r];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Change Color App'),
        backgroundColor: Colors.amber,
        foregroundColor: Colors.white,
      ),
      body: Container(
        // Đặt Alignment để Button ở giữa Container
        alignment: Alignment.center,
        decoration: BoxDecoration(color: bgcolor),
        child: Column(
          // Căn giữa các children theo chiều dọc
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              // ➡️ Gán hàm _changeColors() vào onPressed
              onPressed: _changeColors,
              child: Text('Thay đổi màu'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
