import 'package:flutter/material.dart';

class Myphone extends StatelessWidget {
  const Myphone({super.key});

  // bài có bố cục 4 anh trong một tấm lưới
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: myBody());
  }

  Widget myBody() {
    return Column(
      children: [
        block1(),
        SizedBox(height: 70),
        block2(),
        SizedBox(height: 40),
        block3(),
        //    SizedBox(height: 20),
        // block4(),
        block5(),
      ],
    );
  }

  Widget block1() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          IconButton(
            onPressed: () => {},
            icon: Icon(Icons.notifications),
            color: Colors.black,
          ),
          IconButton(
            onPressed: () => {},
            icon: Icon(Icons.share),
            color: Colors.black,
          ),
        ],
      ),
    );
  }

  Widget block2() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            text: "Welcome,",
            style: TextStyle(
              fontSize: 80,
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        RichText(
          text: TextSpan(
            text: "Charile",
            style: TextStyle(fontSize: 30, color: Colors.black),
          ),
        ),
      ],
    );
  }

  Widget block3() {
    return TextField(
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

  Widget block4() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GridView.count(
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        crossAxisCount: 2,
        children: [
          Image(
            image: NetworkImage(
              "https://tse1.mm.bing.net/th/id/OIP.TNfppTG65I3Frs_Fsgu3IgHaE8?pid=Api&P=0&h=220",
            ),
            fit: BoxFit.cover,
          ),
          Image(
            image: NetworkImage(
              "https://cdn3.ivivu.com/2023/03/V%E1%BA%A1n-L%C3%BD-Tr%C6%B0%E1%BB%9Dng-Th%C3%A0nh-ivivu-2.jpg",
            ),
            fit: BoxFit.cover,
          ),
          Image(
            image: NetworkImage(
              "https://tse4.mm.bing.net/th/id/OIP.eXXGhP84FVRkC4w4XXLbTAHaEK?pid=Api&P=0&h=220",
            ),
            fit: BoxFit.cover,
          ),
          Image(
            image: NetworkImage(
              "https://tse3.mm.bing.net/th/id/OIP.uP5-g5HqsvEGg058S7znSQHaE7?pid=Api&P=0&h=220",
            ),
            fit: BoxFit.cover,
          ),
        ],
      ),
    );
  }

  Widget block5() {
    final List<String> images = [
      "lib/assets/images/anh1.jpg",
      "lib/assets/images/anh2.jpg",
      "lib/assets/images/anh3.jpg",
      "lib/assets/images/anh4.jpg",
    ];
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const Text(
            'Saved Places',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: images.length,
            itemBuilder: (context, index) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(images[index], fit: BoxFit.cover),
              );
            },
          ),
        ],
      ),
    );
  }
}
