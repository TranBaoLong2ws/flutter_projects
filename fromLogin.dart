import 'package:flutter/material.dart';
import 'fromRegister.dart';

class fromLogin extends StatefulWidget {
  const fromLogin({super.key});

  @override
  State<fromLogin> createState() => _fromLoginState();
}

class _fromLoginState extends State<fromLogin> {
  final TextEditingController user = TextEditingController();
  final TextEditingController password = TextEditingController();

  bool _isObscure = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Đăng Nhập"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: user,
              decoration: InputDecoration(
                labelText: "Tên đăng nhập",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: password,
              obscureText: _isObscure,
              decoration: InputDecoration(
                labelText: "Mật khẩu",
                border: OutlineInputBorder(),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      _isObscure = !_isObscure;
                    });
                  },
                  icon: Icon(
                    _isObscure ? Icons.visibility : Icons.visibility_off,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),
            const SizedBox(height: 24),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      String username = user.text.trim();
                      String pass = password.text.trim();

                      if (username == "admin" && pass == "123") {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => weLcome()),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Sai tên đăng nhập hoặc mật khẩu"),
                          ),
                        );
                      }
                    },
                    child: Text("Đăng nhập"),
                  ),
                ),

                const SizedBox(width: 12), // khoảng cách giữa 2 nút

                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => FromDangKy()),
                      );
                    },
                    child: Text("Đăng ký"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class weLcome extends StatelessWidget {
  const weLcome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Text("Welcome to From Login!"));
  }
}
