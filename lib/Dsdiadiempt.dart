import 'package:flutter/material.dart';

void main() {
  runApp(const Dsdiadiempt());
}

class Dsdiadiempt extends StatelessWidget {
  const Dsdiadiempt({super.key});
@override
Widget build(BuildContext context){
  return MaterialApp(home:MyPlace(),
  );
}
  
  }
class MyPlace extends StatelessWidget {
const MyPlace({super.key});

 @override
 Widget build(BuildContext context) {
 // Scaffold là khung sườn chính, giữ nguyên
 return Scaffold(
 // Đặt màu nền xám nhạt giống trong ảnh
 backgroundColor: Colors.grey[100],
 body: myBody());
 }

 // myBody chứa toàn bộ nội dung của trang
Widget myBody() {
 // Dữ liệu mẫu cho 3 khách sạn
 // (Tôi dùng ảnh placeholder, bạn có thể thay bằng link ảnh thật)
 final hotel1 = {
 "imageUrl": "https://cf.bstatic.com/xdata/images/hotel/square600/752352233.webp?k=ce09835548b5d99d6ec1bf5f90508ca81602a0d6dea26cc3983ab1ed6a07ec14&o=",
 "title": "aNhill Boutique",
 "rating": "9,5",
 "ratingText": "Xuất sắc",
 "reviewCount": "95",
 "location": "Huế • Cách bạn 0,6km",
 "roomInfo": "1 suite riêng tư: 1 giường",
 "price": "109",
"priceInfo": "Đã bao gồm thuế và phí",
"hasBreakfast": true,
"specialInfo": null,
 };

 final hotel2 = {
 "imageUrl": "https://cf.bstatic.com/xdata/images/hotel/square600/759953476.webp?k=264464b9a39687f9ec25a88f0e6c3228b651220521f0c0202db819d2d806b538&o=",
 "title": "An Nam Hue Boutique",
 "rating": "9,2",
 "ratingText": "Tuyệt hảo",
 "reviewCount": "34",
 "location": "Cư Chánh • Cách bạn 0,9km",
 "roomInfo": "1 phòng khách sạn: 1 giường",
"price": "20",
 "priceInfo": "Đã bao gồm thuế và phí",
"hasBreakfast": true,
 "specialInfo": null,
 };

 final hotel3 = {
"imageUrl": "https://cf.bstatic.com/xdata/images/hotel/square600/652640983.webp?k=955806fa9fddfc4ec035e5f18285a27e0e385d60688dfd448138468d35bbe8f4&o=",
"title": "Hue Jade Hill Villa",
 "rating": "8,0",
 "ratingText": "Rất tốt",
 "reviewCount": "1",
"location": "Cư Chánh • Cách bạn 1,3km",
 "roomInfo": "1 biệt thự nguyên căn...",
"price": "285",
 "priceInfo": "Chỉ còn 1 căn...",
 "hasBreakfast": false,
 "specialInfo": "✓ Không cần thanh toán trước",
 };

 // Bọc nội dung trong SafeArea và SingleChildScrollView
 // để có thể cuộn khi danh sách dài
 return SafeArea(
 child: SingleChildScrollView(
 child: Column(
 crossAxisAlignment: CrossAxisAlignment.start,
 children: [
 // 1. Thanh AppBar màu xanh
 _buildAppBar(),

 // 2. Thanh Filter (Sắp xếp, Lọc, Bản đồ)
_buildFilterBar(),

// 3. Gọi block4() để hiển thị số lượng chỗ nghỉ
 block4(),

 // 4. Gọi block3() nhiều lần cho mỗi khách sạn
// Block này đã được sửa lại để nhận tham số
 block3(
imageUrl: hotel1['imageUrl'] as String,
 title: hotel1['title'] as String,
 rating: hotel1['rating'] as String,
 ratingText: hotel1['ratingText'] as String,
 reviewCount: hotel1['reviewCount'] as String,
 location: hotel1['location'] as String,
 roomInfo: hotel1['roomInfo'] as String,
 price: hotel1['price'] as String,
 priceInfo: hotel1['priceInfo'] as String,
hasBreakfast: hotel1['hasBreakfast'] as bool,
 specialInfo: hotel1['specialInfo'] as String?,
),

block3(
 imageUrl: hotel2['imageUrl'] as String,
title: hotel2['title'] as String,
rating: hotel2['rating'] as String,
ratingText: hotel2['ratingText'] as String,
 reviewCount: hotel2['reviewCount'] as String,
 location: hotel2['location'] as String,
 roomInfo: hotel2['roomInfo'] as String,
 price: hotel2['price'] as String,
priceInfo: hotel2['priceInfo'] as String,
 hasBreakfast: hotel2['hasBreakfast'] as bool,
specialInfo: hotel2['specialInfo'] as String?,
),

 block3(
 imageUrl: hotel3['imageUrl'] as String,
 title: hotel3['title'] as String,
 rating: hotel3['rating'] as String,
ratingText: hotel3['ratingText'] as String,
 reviewCount: hotel3['reviewCount'] as String,
 location: hotel3['location'] as String,
 roomInfo: hotel3['roomInfo'] as String,
price: hotel3['price'] as String,
 priceInfo: hotel3['priceInfo'] as String,
 hasBreakfast: hotel3['hasBreakfast'] as bool,
 specialInfo: hotel3['specialInfo'] as String?,
 ),
],
),
),
 );
}

// --- WIDGET PHỤ ---

/// Widget cho thanh AppBar màu xanh
 Widget _buildAppBar() {
return Container(
 padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
 decoration: BoxDecoration(
color: Colors.blue[700],
borderRadius: const BorderRadius.only(
 bottomLeft: Radius.circular(16),
bottomRight: Radius.circular(16),
),
 boxShadow: [
 BoxShadow(
 color: Colors.black.withOpacity(0.2),
 blurRadius: 5,
 offset: const Offset(0, 3),
 ),
 ],
),
 child: Row(
 children: [
 const Icon(Icons.arrow_back, color: Colors.white, size: 28),
 const SizedBox(width: 16),
 Column(
  crossAxisAlignment: CrossAxisAlignment.start,
children: const [
 Text(
 "Xung quanh vị trí hiện tại",
style: TextStyle(
 color: Colors.white,
 fontSize: 18,
 fontWeight: FontWeight.bold,
),
),
 SizedBox(height: 2),
Text(
 "23 thg 10 – 24 thg 10",
style: TextStyle(
 color: Colors.white70,
fontSize: 14,
 ),
 ),
],
 ),
 ],
),
);
 }

/// Widget cho thanh Filter (Sắp xếp, Lọc, Bản đồ)
 Widget _buildFilterBar() {
 return Padding(
 padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
child: Row(
 mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: [
 _buildFilterButton(icon: Icons.swap_vert, text: "Sắp xếp"),
 _buildFilterButton(icon: Icons.filter_list, text: "Lọc"),
 _buildFilterButton(icon: Icons.map_outlined, text: "Bản đồ"),
 ],
 ),
);
 }

 /// Widget con cho một nút filter
 Widget _buildFilterButton({required IconData icon, required String text}) {
 return Row(
children: [
 Icon(icon, color: Colors.black87),
 const SizedBox(width: 8),
Text(
 text,
style: const TextStyle(
 fontSize: 16,
 fontWeight: FontWeight.w600,
 color: Colors.black87,
 ),
 ),
],
 );
 }

 // --- CÁC BLOCK CỦA THẦY ĐÃ ĐƯỢC SỬA LẠI ---

/// Block 3: Đã sửa lại để hiển thị MỘT CARD KHÁCH SẠN
/// Bố cục phức tạp này được xây dựng bằng Row và Column
 Widget block3({
 required String imageUrl,
 required String title,
 required String rating,
 required String ratingText,
 required String reviewCount,
required String location,
required String roomInfo,
 required String price,
 required String priceInfo,
 bool hasBreakfast = false,
 String? specialInfo,
 }) {
 return Padding(
   // Thêm padding ngang để Card cách lề
 padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
child: Card(
 elevation: 3,
 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
 clipBehavior: Clip.antiAlias, // Để bo tròn ảnh
child: Row(
 crossAxisAlignment: CrossAxisAlignment.start,
children: [
 // ------------------------- Cột 1: Ảnh -------------------------
Stack(
children: [
 Image.network(
 imageUrl,
 width: 130,
 height: 210, // Tăng chiều cao để chứa đủ thông tin
 fit: BoxFit.cover,
),
// Thêm tag "Bao bữa sáng"
 if (hasBreakfast)
 Positioned(
 top: 8,
 left: 8,
child: Container(
 padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
 decoration: BoxDecoration(
 color: Colors.green[600],
 borderRadius: BorderRadius.circular(4),
 ),
 child: const Text(
 "Bao bữa sáng",
 style: TextStyle(
color: Colors.white,
 fontSize: 11,
fontWeight: FontWeight.w600,
),
 ),
 ),
),
],
 ),

 // ------------------------- Cột 2: Thông tin -------------------------
 // Dùng Expanded để cột này lấp đầy phần trống
 Expanded(
 child: Padding(
 padding: const EdgeInsets.all(12.0),
 child: Column(
 crossAxisAlignment: CrossAxisAlignment.start,
children: [
 // Hàng 1: Tiêu đề
 Text(
title,
 style: const TextStyle(
 fontSize: 17,
fontWeight: FontWeight.bold,
),
maxLines: 2,
 overflow: TextOverflow.ellipsis,
),
 const SizedBox(height: 6),

 // Hàng 2: Đánh giá
Row(
 children: [
Container(
 padding: const EdgeInsets.symmetric(
 horizontal: 6, vertical: 2),
 decoration: BoxDecoration(
 color: Colors.blue[800],
 borderRadius: BorderRadius.circular(4),
 ),
 child: Text(
rating,
 style: const TextStyle(
 color: Colors.white,
 fontWeight: FontWeight.bold,
 fontSize: 13,
 ),
),
 ),
const SizedBox(width: 6),
Text(
 "$ratingText · $reviewCount đánh giá",
style:
 const TextStyle(fontSize: 13, color: Colors.black54),
),
],
 ),
const SizedBox(height: 6),

// Hàng 3: Vị trí
 Row(
 children: [
 const Icon(Icons.location_on,
 size: 16, color: Colors.black54),
 const SizedBox(width: 4),
 Expanded(
 child: Text(
 location,
 style: const TextStyle(
 fontSize: 13, color: Colors.black54),
 overflow: TextOverflow.ellipsis,
),
 ),
 ],
 ),
 const SizedBox(height: 8),

// Hàng 4: Thông tin phòng
 Text(
 roomInfo,
style: const TextStyle(
fontSize: 13,
fontWeight: FontWeight.w600,
 ),
 ),

 // Hàng 5: Thông tin đặc biệt (nếu có)
if (specialInfo != null) ...[
 const SizedBox(height: 8),
 Text(
 specialInfo,
 style: TextStyle(
 fontSize: 13,
 color: Colors.green[800],
 fontWeight: FontWeight.w600),
 maxLines: 2,
 ),
],

 // Hàng 6: Giá tiền (căn phải)
 const SizedBox(height: 10),
 Align(
 alignment: Alignment.centerRight,
 child: Column(
 crossAxisAlignment: CrossAxisAlignment.end,
children: [
Text(
 "US\$$price",
 style: const TextStyle(
 fontSize: 20,
 fontWeight: FontWeight.bold,
color: Colors.black,
 ),
 ),
Text(
 priceInfo,
style: const TextStyle(
 fontSize: 12, color: Colors.black54),
 textAlign: TextAlign.right,
 ),
 ],
 ),
 ),
 ],
),
),
 ),

// ------------------------- Cột 3: Nút Tim -------------------------
 Padding(
 padding: const EdgeInsets.only(top: 8, right: 8),
 child: Icon(Icons.favorite_border, color: Colors.black54),
 ),
 ],
 ),
),
 );
}

 /// Block 4: Đã sửa lại để hiển thị TỔNG SỐ CHỖ NGHỈ
Widget block4() {
 var content = "757 chỗ nghỉ"; // Thay nội dung cũ
return Padding(
// Thêm padding cho khớp với thiết kế
padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
child: Text(
content,
style: const TextStyle(
 fontSize: 18,
 fontWeight: FontWeight.bold,
 color: Colors.black87,
 ),
 ),
 );
 }
}


