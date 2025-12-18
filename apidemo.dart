import 'package:flutter/material.dart';
import 'api_service.dart';

class Apidemo extends StatefulWidget {
  const Apidemo({super.key});

  @override
  State<Apidemo> createState() => _ApidemoState();
}

class _ApidemoState extends State<Apidemo> {
  String result = "API chưa gọi";

  void fetchData() async {
    final api = ApiService();
    try {
      var data = await api.getPost();
      setState(() {
        result = data.toString();
      });
    } catch (e) {
      setState(() {
        result = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dio API Demo")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ElevatedButton(onPressed: fetchData, child: const Text("Gọi API")),
            const SizedBox(height: 20),
            Text(result),
          ],
        ),
      ),
    );
  }
}
