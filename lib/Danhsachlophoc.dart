import 'package:flutter/material.dart';

void main() {
  runApp(const DanhsachLophoc());
}

class DanhsachLophoc extends StatelessWidget {
  const DanhsachLophoc({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Classroom UI',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const ClassroomListScreen(),
    );
  }
}

// ================= MODEL DỮ LIỆU =================
class Course {
  final String title;
  final String section;
  final String studentCount;
  final String imagePath; // Sử dụng đường dẫn ảnh

  Course({
    required this.title,
    required this.section,
    required this.studentCount,
    required this.imagePath,
  });
}

// ================= MÀN HÌNH CHÍNH =================
class ClassroomListScreen extends StatefulWidget {
  const ClassroomListScreen({super.key});

  @override
  State<ClassroomListScreen> createState() => _ClassroomListScreenState();
}

class _ClassroomListScreenState extends State<ClassroomListScreen> {
  // Dữ liệu mẫu (Bạn hãy sửa tên file ảnh 'hinh1.jpg' thành tên file thật của bạn)
  final List<Course> courses = [
    Course(
      title: "XML và ứng dụng - Nhóm 1",
      section: "2025-2026.1.TIN4583.001",
      studentCount: "58 học viên",
      imagePath: "assets/images/hinh1.jpg", 
    ),
    Course(
      title: "Lập trình ứng dụng cho các thiết bị di động - Nhóm 1",
      section: "2025-2026.1.TIN4403.006",
      studentCount: "55 học viên",
      imagePath: "assets/images/hinh1.jpg",
    ),
    Course(
      title: "Lập trình ứng dụng cho các thiết bị di động - Nhóm 2",
      section: "2025-2026.1.TIN4403.005",
      studentCount: "52 học viên",
      imagePath: "assets/images/hinh1.jpg",
    ),
    Course(
      title: "Lập trình ứng dụng cho các thiết bị di động - Nhóm 3",
      section: "2025-2026.1.TIN4403.004",
      studentCount: "50 học viên",
      imagePath: "assets/images/hinh1.jpg",
    ),
    Course(
      title: "Lập trình ứng dụng cho các thiết bị di động - Nhóm 4",
      section: "2025-2026.1.TIN4403.003",
      studentCount: "52 học viên",
      imagePath: "assets/images/hinh1.jpg",
    ),
  ];

  // Hàm xóa lớp học
  void _deleteCourse(int index) {
    setState(() {
      courses.removeAt(index);
    });
    
    // Hiển thị thông báo
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Đã hủy đăng ký lớp học"),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Google Classroom", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.grey),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle, size: 32, color: Colors.grey),
            onPressed: () {},
          )
        ],
      ),
      body: courses.isEmpty 
        ? const Center(child: Text("Không còn lớp học nào")) 
        : ListView.separated(
            padding: const EdgeInsets.all(10),
            itemCount: courses.length,
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              return CourseCard(
                course: courses[index],
                onDelete: () => _deleteCourse(index),
              );
            },
          ),
    );
  }
}

// ================= WIDGET THẺ LỚP HỌC =================
class CourseCard extends StatelessWidget {
  final Course course;
  final VoidCallback onDelete;

  const CourseCard({
    super.key, 
    required this.course,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 140,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        // CẤU HÌNH ẢNH NỀN TẠI ĐÂY
        image: DecorationImage(
          image: AssetImage(course.imagePath), 
          fit: BoxFit.cover, // Ảnh sẽ phủ kín khung
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 1,
            blurRadius: 3,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Lớp phủ màu đen mờ để chữ dễ đọc hơn trên nền ảnh (Tùy chọn)
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.black.withOpacity(0.3), 
            ),
          ),
          
          // Nút 3 chấm (Popup Menu)
          Positioned(
            top: 4,
            right: 4,
            child: PopupMenuButton<String>(
              icon: const Icon(Icons.more_horiz, color: Colors.white),
              onSelected: (value) {
                if (value == 'delete') {
                  onDelete();
                }
              },
              itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                const PopupMenuItem<String>(
                  value: 'delete',
                  child: Row(
                    children: [
                      Icon(Icons.delete, color: Colors.red),
                      SizedBox(width: 8),
                      Text('Hủy đăng ký'),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // Nội dung chữ
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 24.0),
                      child: Text(
                        course.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      course.section,
                      style: const TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ],
                ),
                Text(
                  course.studentCount,
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}