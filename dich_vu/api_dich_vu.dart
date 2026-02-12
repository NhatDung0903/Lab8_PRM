import 'dart:convert';
import 'package:http/http.dart' as http;
import '../mo_hinh/bai_viet.dart';

class ApiDichVu {
  static const _baseUrl = 'https://jsonplaceholder.typicode.com';

  Future<List<BaiViet>> layDanhSachBaiViet() async {
    final url = Uri.parse('$_baseUrl/posts');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => BaiViet.fromJson(e)).toList();
    } else {
      throw Exception('Không tải được dữ liệu (GET)');
    }
  }

  /// BONUS: POST - tạo bài viết mới
  Future<BaiViet> taoBaiViet({
    required String title,
    required String body,
    int userId = 1,
  }) async {
    final url = Uri.parse('$_baseUrl/posts');

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: json.encode({
        'title': title,
        'body': body,
        'userId': userId,
      }),
    );

    // JSONPlaceholder thường trả 201
    if (response.statusCode == 201 || response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      return BaiViet.fromJson(data);
    } else {
      throw Exception('Tạo thất bại (POST) - HTTP ${response.statusCode}');
    }
  }
}
