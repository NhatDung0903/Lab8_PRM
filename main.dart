import 'package:flutter/material.dart';
import 'screens/man_hinh_danh_sach.dart';

/// Lab 8 - Building an API-powered List Screen
/// 
/// Ứng dụng Flutter đơn giản lấy dữ liệu từ REST API (JSONPlaceholder)
/// và hiển thị danh sách bài viết với FutureBuilder + ListView.builder

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab 8 - API List',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Material 3 design
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // Màn hình chính hiển thị danh sách bài viết
      home: const ManHinhDanhSach(),
    );
  }
}
