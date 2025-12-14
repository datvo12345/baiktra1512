import 'package:flutter/material.dart';
import 'dart:async'; // Cần thiết cho Timer

void main() {
  runApp(const Bodemthoigian());
}

class  Bodemthoigian extends StatelessWidget {
  const  Bodemthoigian({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bộ đếm thời gian',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const CountdownScreen(),
    );
  }
}

class CountdownScreen extends StatefulWidget {
  const CountdownScreen({super.key});

  @override
  State<CountdownScreen> createState() => _CountdownScreenState();
}

class _CountdownScreenState extends State<CountdownScreen> {
  // 1. Khai báo TextEditingController
  final TextEditingController _timeController = TextEditingController();

  // Biến trạng thái
  int _currentSeconds = 0; // Số giây hiện tại đang đếm
  Timer? _timer; // Đối tượng Timer
  bool _isRunning = false; // Trạng thái đếm ngược

  // --- LOGIC BỘ ĐẾM THỜI GIAN ---

  // Hàm Bắt đầu đếm ngược
  void _startTimer() {
    // 1. Lấy giá trị từ ô nhập liệu và chuyển sang số nguyên
    final String inputText = _timeController.text.trim();
    final int? initialSeconds = int.tryParse(inputText);

    // Kiểm tra tính hợp lệ của đầu vào
    if (initialSeconds == null || initialSeconds <= 0) {
      _showSnackbar('Vui lòng nhập một số giây hợp lệ (> 0).');
      return;
    }

    // Nếu Timer đang chạy, dừng nó trước
    if (_isRunning) {
      _stopTimer(notify: false);
    }

    // Cập nhật trạng thái
    setState(() {
      _currentSeconds = initialSeconds;
      _isRunning = true;
    });

    // 2. Sử dụng Timer.periodic()
    _timer = Timer.periodic(const Duration(seconds: 1), (Timer timer) {
      if (_currentSeconds < 1) {
        // Hết giờ
        _stopTimer();
        _showAlertDialog('Hết thời gian!');
      } else {
        // Giảm 1 giây
        setState(() {
          _currentSeconds--;
        });
      }
    });
  }

  // Hàm Dừng (Hủy) đếm ngược
  void _stopTimer({bool notify = true}) {
    // 3. Hủy Timer nếu nó đang hoạt động
    if (_timer != null) {
      _timer!.cancel();
      _timer = null;
    }

    // Cập nhật trạng thái
    if (_isRunning) {
      setState(() {
        _isRunning = false;
      });
      if (notify) {
         _showSnackbar('Đã dừng đếm ngược.');
      }
    }
  }

  // Hàm Đặt lại (Reset)
  void _resetTimer() {
    _stopTimer(notify: false);
    setState(() {
      _currentSeconds = 0;
      _timeController.clear();
    });
    _showSnackbar('Đã đặt lại.');
  }

  // --- CÁC HÀM TIỆN ÍCH KHÁC ---

  // Hàm hiển thị Snackbar
  void _showSnackbar(String message) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  // Hàm hiển thị AlertDialog (Thông báo Hết giờ)
  void _showAlertDialog(String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Thông báo'),
          content: Text(message),
          actions: <Widget>[
            TextButton(
              child: const Text('OK'),
              onPressed: () {
                Navigator.of(context).pop(); // Đóng dialog
              },
            ),
          ],
        );
      },
    );
  }

  // 4. Hủy TextEditingController và Timer trong dispose()
  @override
  void dispose() {
    _timeController.dispose(); // Hủy Controller
    _stopTimer(notify: false);   // Hủy Timer (cách tốt nhất là gọi _stopTimer)
    super.dispose();
  }

  // --- GIAO DIỆN NGƯỜI DÙNG ---

  // Định dạng số giây thành chuỗi MM:SS
  String _formatTime(int totalSeconds) {
    int minutes = (totalSeconds ~/ 60);
    int seconds = (totalSeconds % 60);
    String minutesStr = (minutes < 10) ? '0$minutes' : '$minutes';
    String secondsStr = (seconds < 10) ? '0$seconds' : '$seconds';
    return '$minutesStr:$secondsStr';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bộ đếm thời gian'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // Hiển thị thời gian đếm ngược
            Text(
              _formatTime(_currentSeconds),
              style: const TextStyle(fontSize: 80, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),

            // Ô nhập liệu
            TextField(
              controller: _timeController, // Gán Controller
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Nhập số giây để bắt đầu',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.timer),
              ),
              enabled: !_isRunning, // Không cho phép nhập khi đang đếm
            ),
            const SizedBox(height: 20),

            // Các nút điều khiển
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                // Nút Bắt đầu / Tạm dừng
                ElevatedButton.icon(
                  icon: Icon(_isRunning ? Icons.pause : Icons.play_arrow),
                  label: Text(_isRunning ? 'Tạm dừng' : 'Bắt đầu'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _isRunning ? Colors.orange : Colors.green,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                    textStyle: const TextStyle(fontSize: 18),
                  ),
                  onPressed: _isRunning ? _stopTimer : _startTimer,
                ),

                // Nút Đặt lại
                ElevatedButton.icon(
                  icon: const Icon(Icons.refresh),
                  label: const Text('Đặt lại'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueGrey,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                    textStyle: const TextStyle(fontSize: 18),
                  ),
                  onPressed: _resetTimer,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}