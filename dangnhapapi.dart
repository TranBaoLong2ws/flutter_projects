import 'package:flutter/material.dart';
import 'package:flutter_nhom3/meterial_dat.dart';

class ProfileScreen extends StatelessWidget {
  final Map<String, dynamic> user;

  const ProfileScreen({super.key, required this.user});

  // Hàm helper để định dạng địa chỉ từ Map (nếu có)
  String _formatAddress(dynamic address) {
    if (address is Map<String, dynamic>) {
      final city = address['city'] ?? '';
      final addressLine = address['address'] ?? '';
      final postalCode = address['postalCode'] ?? '';

      List<String> parts = [];
      if (addressLine.isNotEmpty) parts.add(addressLine);
      if (city.isNotEmpty) parts.add(city);
      if (postalCode.isNotEmpty) parts.add(postalCode);

      return parts.join(', ');
    }
    return '';
  }

  @override
  Widget build(BuildContext context) {
    final String fullName =
        '${user['firstName'] ?? ''} ${user['lastName'] ?? ''}'.trim();
    final String username = user['username'] ?? 'N/A';
    final String email = user['email'] ?? 'N/A';
    final String imageUrl = user['image'] ?? '';
    final String gender = user['gender'] ?? 'N/A';
    final String phone = user['phone'] ?? 'N/A';
    final String birthDate = user['birthDate'] ?? 'N/A';
    final String address = _formatAddress(user['address']);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Thông tin Profile'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        automaticallyImplyLeading:
            false, // Ngăn không cho quay lại màn hình Login
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // --- ẢNH PROFILE ---
            CircleAvatar(
              radius: 70,
              backgroundColor: Colors.grey.shade300,
              backgroundImage: imageUrl.isNotEmpty
                  ? NetworkImage(imageUrl) as ImageProvider
                  : null,
              child: imageUrl.isEmpty
                  ? const Icon(Icons.person, size: 70, color: Colors.indigo)
                  : null,
            ),
            const SizedBox(height: 15),

            // --- TÊN NGƯỜI DÙNG & EMAIL ---
            Text(
              fullName.isNotEmpty ? fullName : username,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            Text(
              email,
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            const Divider(height: 30, thickness: 1),

            // --- CHI TIẾT THÔNG TIN TRONG CARD ---
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              margin: const EdgeInsets.symmetric(vertical: 10),
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  children: [
                    _buildProfileItem(
                      Icons.person_outline,
                      'Tên đăng nhập',
                      username,
                    ),
                    _buildProfileItem(Icons.male, 'Giới tính', gender),
                    _buildProfileItem(Icons.cake, 'Ngày sinh', birthDate),
                    _buildProfileItem(Icons.phone, 'Số điện thoại', phone),
                    if (address.isNotEmpty)
                      _buildProfileItem(Icons.location_on, 'Địa chỉ', address),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 40),

            // --- NÚT ĐĂNG XUẤT ---
            ElevatedButton.icon(
              onPressed: () {
                // Quay lại màn hình Login bằng cách đẩy màn hình mới vào và xóa các màn hình cũ
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                  (Route<dynamic> route) => false,
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Đã đăng xuất thành công.')),
                );
              },
              icon: const Icon(Icons.logout),
              label: const Text('Đăng Xuất'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade600,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 12,
                ),
                textStyle: const TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileItem(IconData icon, String label, String value) {
    if (value == 'N/A' && label != 'Tên đăng nhập' && value.isEmpty) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.indigo, size: 24),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
