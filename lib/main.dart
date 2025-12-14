import 'package:flutter/material.dart';
import 'package:ktra1412/Bodemthoigian.dart';
import 'package:ktra1412/ChangeColorApp.dart';
import 'package:ktra1412/Danhsachlophoc.dart';
import 'package:ktra1412/Dsdiadiem.dart';
import 'package:ktra1412/Dsdiadiempt.dart';
import 'package:ktra1412/FormDangNhap.dart';
import 'package:ktra1412/FormDangki.dart';
import 'package:ktra1412/NewsApi.dart';
import 'package:ktra1412/ProductApi.dart';
import 'package:ktra1412/loginandprofile.dart';
import 'package:ktra1412/tanggiamso.dart';

void main() {
  runApp(const MyApp());
}

// 1. Cấu hình App chính
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bài Tập Của Tôi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true, // Sử dụng giao diện Material 3 hiện đại
      ),
      home: const MenuPage(),
    );
  }
}

// 2. Class Model để định nghĩa dữ liệu cho một bài tập
class Exercise {
  final String title;       // Tên bài tập
  final String description; // Mô tả ngắn
  final IconData icon;      // Icon đại diện
  final Widget destination; // Trang đích sẽ chuyển đến

  Exercise({
    required this.title,
    required this.description,
    required this.icon,
    required this.destination,
  });
}

// 3. Trang Menu (Danh sách bài tập)
class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    // --- DANH SÁCH DỮ LIỆU BÀI TẬP (Khai báo tại đây) ---
    final List<Exercise> exercises = [
      Exercise(
        title: 'Bài tập 1: Danh sách lớp học',
        description: 'Hiển thị các danh sách lớp học',
        icon: Icons.waving_hand,
        destination: const DanhsachLophoc(),
      ),
        Exercise(
        title: 'Bài tập 2: Danh sách địa điểm',
        description: 'Hiển thị các địa điểm',
        icon: Icons.waving_hand,
        destination: const Dsdiadiem(),
      ),
      Exercise(
        title: 'Bài tập 3: Danh sách địa điểm phức tạp',
        description: 'Hiển thị các địa điểm phức tạp',
        icon: Icons.calculate,
        destination: const Dsdiadiempt(),
      ),
      Exercise(
        title: 'Bài tập 4: Đếm ngược',
        description: 'Bộ đếm ngược thời gian',
        icon: Icons.check_box,
        destination: const Bodemthoigian(),
      ),
        Exercise(
        title: 'Bài tập 5: Đổi màu',
        description: 'Ứnh dụng đổi màu',
        icon: Icons.check_box,
        destination: const ChangeColorsApp(),
      ),
        Exercise(
        title: 'Bài tập 6: Tăng giảm số',
        description: 'Tăng giảm số và đổi màu theo số tăng giảm',
        icon: Icons.check_box,
        destination: const Tanggiamso(),
      ),
        Exercise(
        title: 'Bài tập 7: Form Đăng kí',
        description: 'Form đăng kí và hiển thị',
        icon: Icons.check_box,
        destination: const FormDangKy(),
      ),
        Exercise(
        title: 'Bài tập 8: Form Đăng nhập ',
        description: 'Form đăng nhập và hiển thị',
        icon: Icons.check_box,
        destination: const FormDangnhaptk(),
      ),
        Exercise(
        title: 'Bài tập 9: ApiSanPham',
        description: 'Danh sách các sản phẩm',
        icon: Icons.check_box,
        destination: const ProductApi(),
      ),
        Exercise(
        title: 'Bài tập 10: Api đọc báo',
        description: 'Trang đọc báo',
        icon: Icons.check_box,
        destination: const NewsApi(),
      ),
       Exercise(
        title: 'Bài tập 11: Đăng nhập và Profile',
        description: 'Form Đăng nhập chuyển hướng đến Profile cá nhân',
        icon: Icons.cloud,
        destination: const LoginandProfile(),
      ),
    ];
    // ----------------------------------------------------

    return Scaffold(
      appBar: AppBar(
        title: const Text('Danh sách bài tập'),
        centerTitle: true,
        backgroundColor: Colors.blue.shade100,
      ),
      backgroundColor: Colors.grey.shade50,
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: exercises.length,
        itemBuilder: (context, index) {
          final item = exercises[index];
          
          return Card(
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () {
                // Hành động khi bấm vào thẻ -> Chuyển hướng
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => item.destination),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    // Icon bên trái
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(item.icon, color: Colors.blue, size: 28),
                    ),
                    const SizedBox(width: 16),
                    // Nội dung chữ ở giữa
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.title,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item.description,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Nút xem hoặc mũi tên bên phải
                    const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// 4. Trang chi tiết bài tập (Placeholder)
// Đây là trang mẫu, bạn sẽ thay thế bằng các file bài tập thực tế của bạn
class ExerciseDetailScreen extends StatelessWidget {
  final String title;

  const ExerciseDetailScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.code, size: 80, color: Colors.orange),
            const SizedBox(height: 20),
            Text(
              'Nội dung của $title sẽ hiển thị ở đây',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context); // Quay lại menu
              },
              child: const Text('Quay lại Menu'),
            ),
          ],
        ),
      ),
    );
  }
}