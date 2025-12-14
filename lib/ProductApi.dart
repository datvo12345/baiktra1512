import 'package:flutter/material.dart';

void main() {
  runApp(const ProductApi());
}

class ProductApi extends StatelessWidget {
  const ProductApi({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shop UI Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Sử dụng màu nền hơi xám nhẹ giống trình duyệt
        scaffoldBackgroundColor: const Color(0xFFF9F9F9),
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const ProductListPage(),
    );
  }
}

// 1. Model dữ liệu sản phẩm
class Product {
  final String title;
  final String imageUrl;
  final double price;
  final double rating;
  final int reviewCount; // Số lượng review (ảo)

  Product({
    required this.title,
    required this.imageUrl,
    required this.price,
    required this.rating,
    this.reviewCount = 100,
  });
}

class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  // 2. Dữ liệu giả lập (Giống trong hình của bạn lấy từ FakeStoreAPI)
  final List<Product> products = [
    Product(
      title: 'Fjallraven - Foldsack No. 1 Backpack, Fits 15 Laptops',
      imageUrl: 'https://img.lazcdn.com/g/p/13e4959046d1d5461896bf78c05d23cb.jpg_720x720q80.jpg',
      price: 109.95,
      rating: 3.9,
    ),
    Product(
      title: 'Mens Casual Premium Slim Fit T-Shirts',
      imageUrl: 'https://cf.shopee.vn/file/a4396169598dd2dd9c1b969ec7ab29ef',
      price: 22.3,
      rating: 4.1,
    ),
    Product(
      title: 'Mens Cotton Jacket',
      imageUrl: 'https://vn-test-11.slatic.net/p/efffe6edc026c0fc1dff3e1b86408602.jpg',
      price: 55.99,
      rating: 4.7,
    ),
    Product(
      title: 'Mens Casual Slim Fit',
      imageUrl: 'https://vn-test-11.slatic.net/p/59f31c8a59ce3fbc2394fd55c3aafe2d.png',
      price: 15.99,
      rating: 2.1,
    ),
    // Thêm vài sản phẩm demo để lưới dài hơn
    Product(
      title: 'John Hardy Women\'s Legends Naga Gold & Silver Dragon',
      imageUrl: 'https://fakestoreapi.com/img/71pWzhdJNwL._AC_UL640_QL65_ML3_.jpg',
      price: 695.0,
      rating: 4.6,
    ),
    Product(
      title: 'Solid Gold Petite Micropave',
      imageUrl: 'https://fakestoreapi.com/img/61sbMiUnoGL._AC_UL640_QL65_ML3_.jpg',
      price: 168.0,
      rating: 3.9,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // Lấy chiều rộng màn hình để tính toán tỷ lệ khung hình (aspect ratio)
    var size = MediaQuery.of(context).size;
    
    /* * Công thức tính childAspectRatio:
     * Điều chỉnh số này để card không bị quá dài hoặc quá ngắn.
     * Web/Mobile có thể cần tỷ lệ khác nhau.
     */
    final double itemHeight = (size.height - kToolbarHeight - 24) / 2;
    final double itemWidth = size.width / 2;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Tiêu đề
              const Text(
                "Danh sách sản phẩm",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w400, // Font mỏng nhẹ giống hình
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 16),
              
              // Lưới sản phẩm
              Expanded(
                child: GridView.builder(
                  itemCount: products.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, // 2 Cột
                    crossAxisSpacing: 12, // Khoảng cách ngang giữa các item
                    mainAxisSpacing: 12, // Khoảng cách dọc giữa các item
                    childAspectRatio: 0.68, // Tỷ lệ chiều rộng / chiều cao của Card
                  ),
                  itemBuilder: (context, index) {
                    return ProductCard(product: products[index]);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// 3. Widget hiển thị từng sản phẩm (Product Card)
class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        // Đổ bóng nhẹ giống trong hình
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Phần hình ảnh
          Expanded(
            flex: 3, // Chiếm phần lớn không gian
            child: Padding(
              padding: const EdgeInsets.all(20.0), // Padding bên trong ảnh để ảnh không bị sát viền
              child: Center(
                child: Image.network(
                  product.imageUrl,
                  fit: BoxFit.contain, // Đảm bảo thấy toàn bộ sản phẩm
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Center(child: CircularProgressIndicator(strokeWidth: 2, color: Colors.grey[300]));
                  },
                  errorBuilder: (context, error, stackTrace) => 
                      const Icon(Icons.broken_image, size: 50, color: Colors.grey),
                ),
              ),
            ),
          ),
          
          // Phần thông tin (Tên, Giá, Rating)
          Expanded(
            flex: 2, 
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end, // Đẩy nội dung xuống dưới
                children: [
                  // Tên sản phẩm
                  Text(
                    product.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),
                  
                  // Giá tiền
                  Text(
                    "\$${product.price}",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFE53935), // Màu đỏ cam giống hình
                    ),
                  ),
                  const SizedBox(height: 4),
                  
                  // Rating (Sao + Số điểm)
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 16),
                      const SizedBox(width: 4),
                      Text(
                        "${product.rating}",
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.grey,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}