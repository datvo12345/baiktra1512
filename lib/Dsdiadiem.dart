import 'package:flutter/material.dart';

void main() {
  runApp(const Dsdiadiem());
}

class Dsdiadiem extends StatelessWidget {
  const Dsdiadiem({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Travel App UI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Roboto', // Sử dụng font chữ hiện đại, nếu cần
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Scaffold là khung cơ bản của màn hình
    return Scaffold(
      backgroundColor: Colors.white,
      // SingleChildScrollView giúp nội dung có thể cuộn nếu màn hình nhỏ
      body: SingleChildScrollView(
        child: Padding(
          // Padding tổng thể: trên 50 để tránh thanh trạng thái, trái phải 20
          padding: const EdgeInsets.fromLTRB(20.0, 50.0, 20.0, 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, // Căn chỉnh nội dung về phía trái
            children: <Widget>[
              // 1. HEADER (Row)
              const HeaderSection(),
              const SizedBox(height: 20),

              // 2. LỜI CHÀO (RichText / Text)
              const WelcomeSection(userName: 'Charlie'),
              const SizedBox(height: 30),

              // 3. THANH TÌM KIẾM (TextField)
              const SearchBar(),
              const SizedBox(height: 30),

              // 4. TIÊU ĐỀ "Saved Places"
              const Text(
                'Saved Places',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),

              // 5. LƯỚI ĐỊA ĐIỂM (GridView)
              const SavedPlacesGrid(),
            ],
          ),
        ),
      ),
    );
  }
}


// ============== CÁC WIDGET THÀNH PHẦN ==============

// 1. Header (Biểu tượng chuông và star)
class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    // Row để sắp xếp các thành phần theo chiều ngang
    return Row(
      mainAxisAlignment: MainAxisAlignment.end, // Đẩy các icon về bên phải
      children: const <Widget>[
        // Biểu tượng chuông báo
        IconButton(
          icon: Icon(Icons.notifications_none, size: 28),
          onPressed: null,
        ),
        // Biểu tượng star (hoặc có thể dùng icon avatar)
        IconButton(
          icon: Icon(Icons.star, size: 28),
          onPressed: null,
        ),
      ],
    );
  }
}

// 2. Lời chào
class WelcomeSection extends StatelessWidget {
  final String userName;
  const WelcomeSection({required this.userName, super.key});

  @override
  Widget build(BuildContext context) {
    // Column để sắp xếp "Welcome," và "Charlie" theo chiều dọc
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start, // Căn chỉnh sang trái
      children: <Widget>[
        const Text(
          'Welcome,',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 32,
           
            color: Colors.black54,
          ),
        ),
        Text(
          userName, //
          style: const TextStyle(
            fontSize: 48,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ],
    );
  }
}

// 3. Thanh tìm kiếm
class SearchBar extends StatelessWidget {
  const SearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField( //
      decoration: InputDecoration(
        hintText: 'Search', //
        hintStyle: const TextStyle(color: Colors.grey),
        prefixIcon: const Icon(Icons.search, color: Colors.blueAccent), // Biểu tượng kính lúp
        
        // Cấu hình border để tạo viền bo tròn
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: const BorderSide(color: Colors.blueAccent),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: const BorderSide(color: Colors.blueAccent, width: 2.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: const BorderSide(color: Colors.blueAccent, width: 3.0),
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 10.0),
      ),
    );
  }
}

// 5. Lưới Địa điểm
class SavedPlacesGrid extends StatelessWidget {
  const SavedPlacesGrid({super.key});

  @override
  Widget build(BuildContext context) {
    // GridView.count tạo lưới với số cột cố định
    return GridView.count(
      crossAxisCount: 2, // 2 cột
      crossAxisSpacing: 15, // Khoảng cách ngang giữa các ô
      mainAxisSpacing: 15, // Khoảng cách dọc giữa các ô
      shrinkWrap: true, // Quan trọng khi nằm trong SingleChildScrollView
      physics: const NeverScrollableScrollPhysics(), // Vô hiệu hóa cuộn cho GridView
      childAspectRatio: 1.25, // Tỷ lệ chiều rộng/chiều cao của mỗi ô (để làm thẻ hơi dẹt)
      
      children: const <Widget>[
        // Các thẻ địa điểm, sử dụng đường dẫn asset đã khai báo 
        PlaceCard(imagePath: 'assets/torri.png'), 
        PlaceCard(imagePath: 'assets/pngtree-outline-simplicity-drawing-of-sagrada-familia-landmark-front-elevation-view-png-image_9221174.png'),
        PlaceCard(imagePath: 'assets/pngtree-gray-medieval-castle-with-turrets-png-image_12009587.png'),
        PlaceCard(imagePath: 'assets/pngtree-colosseum-rome-italy-famous-landmark-png-image_11912229.png'),
      ],
    );
  }
}

// Widget tùy chỉnh cho từng địa điểm trong lưới
class PlaceCard extends StatelessWidget {
  final String imagePath;

  const PlaceCard({required this.imagePath, super.key});

  @override
  Widget build(BuildContext context) {
    // ClipRRect để bo tròn các góc của hình ảnh
    return ClipRRect(
      borderRadius: BorderRadius.circular(15.0),
      child: Image.asset(
        imagePath,
        fit: BoxFit.cover, // Đảm bảo hình ảnh lấp đầy thẻ
      ),
    );
  }
}