import 'package:flutter/material.dart';
import 'package:flutter_nhom3/Exam.dart';

class Myview extends StatelessWidget {
  const Myview({super.key});

  // bài các lợp học trong class room

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(
              context,
              MaterialPageRoute(builder: (context) => HomeScreen()),
            );
          },
          icon: Icon(Icons.arrow_back),
        ),
        title: Text("My View"),
        backgroundColor: Colors.amber,
        foregroundColor: Colors.white,
      ),
      body: myBody(),
    );
  }

  //

  // sàearea
  Widget myBody() {
    return SafeArea(
      child: ListView(
        scrollDirection: Axis.vertical,
        children: [
          block2(),
          block3(),
          block4(),
          block5(),
          block6(),
          block7(),
          block8(),
        ],
        // children: List.generate(10, (index) => block2()), là vòng for tao ra nhiều đối tượng giống nhau
      ),
    );
  }

  Widget block1() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Stack(
        children: [
          Image.network(
            "https://tse4.mm.bing.net/th/id/OIP.2RS1YoInFC90fKg_eWJ09gHaEK?pid=Api&P=0&h=220",
            width: double.infinity,
            height: 200,
            fit: BoxFit.cover,
          ),

          Positioned(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Naruto",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "2025-2026.TIN4583.001",
                      style: TextStyle(color: Colors.white),
                    ),
                    Padding(
                      padding: EdgeInsets.all(10),
                      child: Text("58 học viên"),
                    ),
                  ],
                ),
                IconButton(
                  onPressed: () => const {},
                  icon: const Icon(Icons.more_horiz),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget block3() {
    return Container(
      width: double.infinity,
      height: 100,
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: BoxBorder.all(color: Colors.black),
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: NetworkImage(
            "https://tse1.mm.bing.net/th/id/OIP.InJKkFU49Ov8A9TFsOgDkQHaEK?pid=Api&P=0&h=220",
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Text(
                    "Thám tử lừng danh Conana",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "Thời lượng: 1h30",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Text(
                "60 lượt xem",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          IconButton(
            onPressed: () => {},
            icon: Icon(Icons.more_horiz),
            color: Colors.red,
          ),
        ],
      ),
    );
  }

  Widget block2() {
    return Container(
      height: 100, // chiều cao của hộp
      margin: EdgeInsets.all(10), // khoảng cách giữa các đối tượng
      padding: EdgeInsets.all(
        10,
      ), // khoảng cách giữa đường biên và nội dung bên tronng
      decoration: BoxDecoration(
        border: BoxBorder.all(color: Colors.black),
        borderRadius: BorderRadius.circular(20), // bo tròn các đường
        //color: Colors.amber,
        image: DecorationImage(
          image: NetworkImage(
            "https://tse4.mm.bing.net/th/id/OIP.wK5IbJclIgulVpIffIqLVQHaEK?pid=Api&P=0&h=220",
          ),
          fit: BoxFit.cover, // ảnh phủ kiến background
        ),
      ), // đóng viên hình hộp
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Text("Naruto", style: TextStyle(color: Colors.white)),
                  Text(
                    "Thời lượng: 1h36",
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
              Text("58 lượt xem", style: TextStyle(color: Colors.white)),
            ],
          ),
          IconButton(
            onPressed: () => {},
            icon: Icon(Icons.more_horiz),
            color: Colors.red,
          ),
        ],
      ),
    );
  }

  Widget block4() {
    return Container(
      width: double.infinity,
      height: 100,
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: BoxBorder.all(color: Colors.black),
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: NetworkImage(
            "https://tse1.mm.bing.net/th/id/OIP.FHPEOX_l74QOsE6FS9d_8gHaJQ?pid=Api&P=0&h=220",
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Text(
                    "Thanh gươm duyệt quỷ",
                    style: TextStyle(color: Colors.white),
                  ),
                  Text(
                    "Thời lượng: 2h00",
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
              Text("120 lượt xem", style: TextStyle(color: Colors.white)),
            ],
          ),
          IconButton(
            onPressed: () => {},
            icon: Icon(Icons.more_horiz),
            color: Colors.red,
          ),
        ],
      ),
    );
  }

  Widget block5() {
    return Container(
      width: double.infinity,
      height: 100,
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: BoxBorder.all(color: Colors.black),
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: NetworkImage(
            "https://tse1.mm.bing.net/th/id/OIP.0WOYB4FAYH4ya5s4wK5sMwHaEK?pid=Api&P=0&h=220",
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Text("Vua Hải Tặc", style: TextStyle(color: Colors.white)),
                  Text(
                    "Thời lượng: 1h40 ",
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
              Text("95 lượt xem", style: TextStyle(color: Colors.white)),
            ],
          ),
          IconButton(
            onPressed: () => {},
            icon: Icon(Icons.more_horiz),
            color: Colors.red,
          ),
        ],
      ),
    );
  }

  Widget block6() {
    return Container(
      width: double.infinity,
      height: 100,
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: BoxBorder.all(color: Colors.black),
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: NetworkImage(
            "https://tse2.mm.bing.net/th/id/OIP.sN8nyxose2r_glotwy6F9AHaEK?pid=Api&P=0&h=220",
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Text("Doremon", style: TextStyle(color: Colors.white)),
                  Text(
                    "Thời lượng: 1h40 ",
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
              Text("95 lượt xem", style: TextStyle(color: Colors.white)),
            ],
          ),
          IconButton(
            onPressed: () => {},
            icon: Icon(Icons.more_horiz),
            color: Colors.red,
          ),
        ],
      ),
    );
  }

  Widget block7() {
    return Container(
      width: double.infinity,
      height: 100,
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: BoxBorder.all(color: Colors.black),
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: NetworkImage(
            "https://tse2.mm.bing.net/th/id/OIP.ixwF5RadJnsKVLIyG0gHIAHaEK?pid=Api&P=0&h=220",
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Text("One Puch Man", style: TextStyle(color: Colors.white)),
                  Text(
                    "Thời lượng: 2h40 ",
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
              Text("99 lượt xem", style: TextStyle(color: Colors.white)),
            ],
          ),
          IconButton(
            onPressed: () => {},
            icon: Icon(Icons.more_horiz),
            color: Colors.red,
          ),
        ],
      ),
    );
  }

  Widget block8() {
    return Container(
      width: double.infinity,
      height: 100,
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: BoxBorder.all(color: Colors.black),
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: NetworkImage(
            "https://tse4.mm.bing.net/th/id/OIP.F4zA6DTZD0151-4U-zUm4QHaEc?pid=Api&P=0&h=220",
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Text(
                    "7 viên ngọc rồng",
                    style: TextStyle(color: Colors.white),
                  ),
                  Text(
                    "Thời lượng: 3h40 ",
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
              Text("100 lượt xem", style: TextStyle(color: Colors.white)),
            ],
          ),
          IconButton(
            onPressed: () => {},
            icon: Icon(Icons.more_horiz),
            color: Colors.red,
          ),
        ],
      ),
    );
  }
}
