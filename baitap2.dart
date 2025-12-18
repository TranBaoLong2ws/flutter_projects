import 'package:flutter/material.dart';
import 'package:flutter_nhom3/Exam.dart';

class Baitap2 extends StatelessWidget {
  const Baitap2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HomeScreen()),
              );
            },
            icon: Icon(Icons.arrow_back)),
        title: const Text("My Mobile App"),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          block1(),
          block2(),
          Padding(padding: const EdgeInsets.all(16), child: block3()),
          Expanded(
            // ✅ CHỈ DÙNG 1 EXPANDED Ở ĐÂY
            child: block4(),
          ),
        ],
      ),
    );
  }

  // ===== BLOCK 1 =====
  Widget block1() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        IconButton(onPressed: () {}, icon: const Icon(Icons.notifications)),
        IconButton(onPressed: () {}, icon: const Icon(Icons.share)),
      ],
    );
  }

  // ===== BLOCK 2 =====
  Widget block2() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text("Welcome,", style: TextStyle(fontSize: 40)),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text("Charlie", style: TextStyle(fontSize: 32)),
        ),
      ],
    );
  }

  // ===== BLOCK 3 =====
  Widget block3() {
    return const TextField(
      decoration: InputDecoration(
        hintText: "Search",
        prefixIcon: Icon(Icons.search),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
          borderSide: BorderSide(color: Colors.blue, width: 2),
        ),
      ),
    );
  }

  // ===== BLOCK 4 (GRID ẢNH) =====
  Widget block4() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Text(
            "Save Pictures",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
        Expanded(
          // ✅ GRIDVIEW ĐƯỢC CẤP CHIỀU CAO
          child: GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            padding: const EdgeInsets.all(16),
            children: [
              _imageItem(
                  "https://images.pexels.com/photos/33041/antelope-canyon-lower-canyon-arizona.jpg"),
              _imageItem(
                  "https://images.pexels.com/photos/2166711/pexels-photo-2166711.jpeg"),
              _imageItem(
                  "https://images.pexels.com/photos/247599/pexels-photo-247599.jpeg"),
              _imageItem(
                  "https://images.pexels.com/photos/346529/pexels-photo-346529.jpeg"),
            ],
          ),
        ),
      ],
    );
  }

  Widget _imageItem(String path) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Image.network(path, fit: BoxFit.cover),
    );
  }
}
