import 'package:flutter/material.dart';
import 'package:flutter_nhom3/Screens/NewsListScreen.dart';
import 'package:flutter_nhom3/baitap2.dart';
import 'package:flutter_nhom3/bmi.dart';
import 'package:flutter_nhom3/chang_color_app.dart';
import 'package:flutter_nhom3/countnumber.dart';
import 'package:flutter_nhom3/counttime.dart';
import 'package:flutter_nhom3/meterial_dat.dart';
import 'package:flutter_nhom3/my_product.dart';
import 'package:flutter_nhom3/myplace.dart';
import 'package:flutter_nhom3/services/NewsService.dart';
import 'myview.dart';
import 'myblock.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ===== APP BAR =====
      appBar: AppBar(
        // title: const Text('Danh sách bài tập'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      // ===== MENU (DRAWER) =====
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Menu bài tập',
                style: TextStyle(color: Colors.white, fontSize: 22),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.book),
              title: const Text('My View'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => Myview()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.book_outlined),
              title: const Text('Bài đặt phòng'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => Myblock()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.book_outlined),
              title: const Text('Bài Welcome Charlie'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => Baitap2()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.book_outlined),
              title: const Text('Bài đếm số'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => Countnumberapp()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.book_outlined),
              title: const Text('Bài đặt thời gian đếm'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => CountdownTimerApp()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.book_outlined),
              title: const Text('Bài Thay Đổi Màu Sắc'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ChangColorApp()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.book_outlined),
              title: const Text('Bài Tính Chỉ Số BMI'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => tinhBmi()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.book_outlined),
              title: const Text('Bài Gọi API Quần Áo'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => MyProduct()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.book_outlined),
              title: const Text('Bài Đăng Nhập Hiện Thị Profiles'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => LoginScreen()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.book_outlined),
              title: const Text('Bài Đọc Báo'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => NewsListScreen(
                      service: NewsService(
                        apiKey: "1277a2302bf244258a641d2ff76dfdae",
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),

      // ===== BODY =====
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              width: 500,
              height: 150,
              padding: new EdgeInsets.all(16),
              child: Card(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(5.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,

                            children: [
                              SizedBox(
                                width: 28,
                                child: Icon(
                                  Icons.manage_accounts,
                                  size: 20,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                "Trần Bảo Long",
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(5.0),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 28,
                                child: Icon(
                                  Icons.qr_code,
                                  size: 20,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                "22T1020656",
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(5.0),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 28,
                                child: Icon(
                                  Icons.class_,
                                  size: 20,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                "Mobile App - Nhóm 3",
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: SizedBox(
                        width: 100,
                        height: 100,
                        child: Image.network(
                          "https://tse4.mm.bing.net/th/id/OIP.8ga-_qV61t1yXAntZtpINgHaHa?pid=Api&P=0&h=220",
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                shrinkWrap: true,
                children: [
                  _button(context, title: "Bài tập 1", page: Myview()),
                  _button(context, title: "Bài tập 2", page: Myblock()),
                  _button(context, title: "Bài Tập 3", page: MyProduct()),
                  _button(context, title: "Bài Tập 4", page: Countnumberapp()),
                  _button(context, title: "Bài Tập 5", page: Myplace()),
                  _button(context, title: "Bài Tập 6", page: tinhBmi()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===== NÚT DÙNG CHUNG =====
  Widget _button(
    BuildContext context, {
    required String title,
    required Widget page,
  }) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },
      child: Text(title, style: const TextStyle(fontSize: 18)),
    );
  }
}
