import 'package:flutter/material.dart';
import 'dart:async'; // Cần thiết để sử dụng Timer

class CountdownTimerApp extends StatefulWidget {
  const CountdownTimerApp({super.key});
  // bài đồng đếm thời gian
  @override
  State<CountdownTimerApp> createState() => _CountdownTimerAppState();
}

class _CountdownTimerAppState extends State<CountdownTimerApp> {
  // 1. Dùng TextEditingController cho ô nhập liệu
  final TextEditingController _inputController = TextEditingController();

  // 2. Biến trạng thái
  Timer? _timer; // Biến Timer để điều khiển việc đếm
  int _currentSeconds = 0; // Số giây hiện tại (dùng để đếm ngược)
  bool _isRunning = false; // Trạng thái bộ đếm đang chạy hay không

  // 3. Hàm BẮT ĐẦU đếm ngược
  void _startTimer() {
    // Kiểm tra xem bộ đếm có đang chạy không và lấy giá trị nhập vào
    if (_isRunning) return; // Nếu đang chạy thì không làm gì cả

    // Chuyển đổi giá trị nhập vào thành số nguyên.
    // Nếu không nhập hoặc không hợp lệ, mặc định là 0
    final initialSeconds = int.tryParse(_inputController.text) ?? 0;

    if (initialSeconds <= 0) {
      // Có thể thêm thông báo cho người dùng ở đây nếu cần
      return;
    }

    setState(() {
      _currentSeconds = initialSeconds;
      _isRunning = true;
    });

    // Bắt đầu Timer.periodic (giảm 1 mỗi giây)
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_currentSeconds > 0) {
          _currentSeconds--;
        } else {
          // Hết giờ
          _timer?.cancel();
          _isRunning = false;
          // Hiển thị thông báo "Hết thời gian!"
          _showCompletionDialog();
        }
      });
    });
  }

  // 4. Hàm ĐẶT LẠI (Reset)
  void _resetTimer() {
    // Hủy Timer nếu nó đang chạy
    _timer?.cancel();

    // Đặt lại trạng thái
    setState(() {
      _isRunning = false;
      _currentSeconds = 0;
    });
  }

  // 5. Hàm hiển thị thông báo khi đếm xong
  void _showCompletionDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("⏱️ Hết thời gian!"),
          content: const Text("Bộ đếm đã hoàn tất."),
          actions: <Widget>[
            TextButton(
              child: const Text("OK"),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  // 6. Hàm chuyển đổi số giây thành định dạng MM:SS
  String _formatTime(int totalSeconds) {
    final int minutes = totalSeconds ~/ 60; // Lấy số phút
    final int seconds = totalSeconds % 60; // Lấy số giây còn lại
    // Định dạng thành MM:SS, ví dụ: 01:24
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  // 7. Quan trọng: Hủy Timer trong dispose() để tránh rò rỉ bộ nhớ
  @override
  void dispose() {
    _timer?.cancel();
    _inputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bộ đếm thời gian'),
        backgroundColor: Colors.blue.shade800,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Ô nhập liệu
            const Text(
              'Nhập số giây cần đếm:',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _inputController,
              keyboardType: TextInputType.number, // Chỉ cho phép nhập số
              decoration: InputDecoration(
                border: const OutlineInputBorder(),
                hintText: 'ví dụ: 100',
                enabled: !_isRunning, // Không cho phép chỉnh sửa khi đang chạy
              ),
            ),
            const SizedBox(height: 50),

            // Hiển thị GIÁ TRỊ ĐẾM
            Center(
              child: Column(
                children: [
                  const Text(
                    'Thời gian còn lại:',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _formatTime(_currentSeconds),
                    style: TextStyle(
                      fontSize: 70,
                      fontWeight: FontWeight.bold,
                      color: _isRunning
                          ? Colors.green.shade600
                          : Colors.blueGrey,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 50),

            // Hàng chứa các nút
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Nút BẮT ĐẦU / DỪNG
                ElevatedButton.icon(
                  onPressed: _isRunning
                      ? null
                      : _startTimer, // Không cho phép nhấn nếu đang chạy
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Bắt đầu'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green.shade600,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 15,
                    ),
                    textStyle: const TextStyle(fontSize: 18),
                  ),
                ),

                // Nút ĐẶT LẠI
                ElevatedButton.icon(
                  onPressed: _resetTimer,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Đặt lại'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 15,
                    ),
                    textStyle: const TextStyle(fontSize: 18),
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
