import 'dart:math';
import 'package:flutter/material.dart';

// Hàm main() để chạy ứng dụng
void main() {
  runApp(const Tanggiamso());
}

// MyApp là widget gốc, chứa MaterialApp
class Tanggiamso extends StatefulWidget {
  const Tanggiamso({Key? key}) : super(key: key);

  @override
  State<Tanggiamso> createState() => _TanggiamsoState();
}

class _TanggiamsoState extends State<Tanggiamso> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Counter App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const ChangeColorApp(),
    );
  }
}

class ChangeColorApp extends StatefulWidget {
  const ChangeColorApp({Key? key}) : super(key: key);

  @override
  State<ChangeColorApp> createState() => _ChangeColorAppState();
}

class _ChangeColorAppState extends State<ChangeColorApp> {
  
  int _counter = 0;
  
  // 2. (THAY ĐỔI MỚI) Thêm các biến cho màu ngẫu nhiên
  Color _counterColor = Colors.black; // Bắt đầu với màu đen
  final Random _random = Random(); // Tạo 1 đối tượng Random

  // 3. (THAY ĐỔI MỚI) Hàm helper để tạo màu ngẫu nhiên
  Color _getRandomColor() {
    // Tạo màu ngẫu nhiên
    return Color.fromRGBO(
      _random.nextInt(256), // Red (0-255)
      _random.nextInt(256), // Green (0-255)
      _random.nextInt(256), // Blue (0-255)
      1.0, // Opacity (luôn là 1.0)
    );
  }

  // 4. (THAY ĐỔI MỚI) Cập nhật các hàm logic
  
  // Hàm TĂNG số VÀ ĐỔI MÀU
  void _incrementCounter() {
    setState(() {
      _counter++;
      // Đặt màu số thành một màu ngẫu nhiên
      _counterColor = _getRandomColor();
    });
  }

  // Hàm GIẢM số VÀ ĐỔI MÀU
  void _decrementCounter() {
    setState(() {
      _counter--;
      // Đặt màu số thành một màu ngẫu nhiên
      _counterColor = _getRandomColor();
    });
  }

  // Hàm ĐẶT LẠI số VÀ RESET MÀU
  void _resetCounter() {
    setState(() {
      _counter = 0;
      // Đặt lại màu số về màu đen
      _counterColor = Colors.black;
    });
  }

  // 5. (THAY ĐỔI MỚI) Bỏ hàm _getTextColor() (xanh/đỏ/đen)

  // Hàm myBody()
  Widget myBody() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          const Text(
            'Số hiện tại là:',
            style: TextStyle(fontSize: 24, color: Colors.black),
          ),
          // 6. (THAY ĐỔI MỚI) Text này giờ dùng biến _counterColor
          Text(
            '$_counter',
            style: TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              // Lấy màu từ biến _counterColor trong State
              color: _counterColor, 
            ),
          ),
          const SizedBox(height: 30),

          // Hàng chứa 2 nút Tăng và Giảm
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Nút GIẢM
              ElevatedButton.icon(
                onPressed: _decrementCounter,
                icon: const Icon(Icons.remove),
                label: const Text("Giảm"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                ),
              ),

              // Nút TĂNG
              ElevatedButton.icon(
                onPressed: _incrementCounter,
                icon: const Icon(Icons.add),
                label: const Text("Tăng"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Nút ĐẶT LẠI
          ElevatedButton(
            onPressed: _resetCounter,
            child: const Text("Đặt lại về 0"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  // Hàm build() chính
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tăng Giảm Số (Màu ngẫu nhiên)"),
      ),
      body: myBody(),
    );
  }
}
