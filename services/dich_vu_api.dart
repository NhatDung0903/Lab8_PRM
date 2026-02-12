import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/bai_viet.dart';

/// Service Layer - Xử lý tất cả logic gọi REST API
/// Tách biệt hoàn toàn khỏi UI layer

class DichVuApi {
  /// Base URL của JSONPlaceholder API
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  /// HTTP Client - có thể inject để test
  final http.Client _client;

  /// Constructor với optional client (dependency injection)
  DichVuApi({http.Client? client}) : _client = client ?? http.Client();

  /// Lấy danh sách tất cả bài viết từ API.
  ///
  /// Returns: `List<BaiViet>` nếu thành công.
  /// Throws: [Exception] nếu có lỗi network hoặc server.
  Future<List<BaiViet>> layDanhSachBaiViet() async {
    try {
      // Gọi GET request đến endpoint /posts
      final response = await _client.get(
        Uri.parse('$_baseUrl/posts'),
        headers: {'Content-Type': 'application/json'},
      );

      // Kiểm tra status code
      if (response.statusCode == 200) {
        // Parse JSON response thành List<dynamic>
        final List<dynamic> jsonList = json.decode(response.body);

        // Map từng item sang BaiViet object
        return jsonList.map((json) => BaiViet.fromJson(json)).toList();
      } else {
        // Server trả về lỗi
        throw Exception('Lỗi server: ${response.statusCode}');
      }
    } on http.ClientException catch (e) {
      // Lỗi network (không có kết nối, timeout, etc.)
      throw Exception('Lỗi kết nối mạng: ${e.message}');
    } catch (e) {
      // Các lỗi khác (parse JSON, etc.)
      if (e is Exception) rethrow;
      throw Exception('Đã xảy ra lỗi: $e');
    }
  }

  /// [BONUS] Tạo bài viết mới (POST request)
  /// 
  /// [title] - Tiêu đề bài viết
  /// [body] - Nội dung bài viết
  /// [userId] - ID người dùng
  /// 
  /// Returns: BaiViet đã được tạo (với ID từ server)
  Future<BaiViet> taoBaiViet({
    required String title,
    required String body,
    required int userId,
  }) async {
    try {
      final response = await _client.post(
        Uri.parse('$_baseUrl/posts'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'title': title,
          'body': body,
          'userId': userId,
        }),
      );

      if (response.statusCode == 201) {
        // Parse và trả về bài viết mới
        return BaiViet.fromJson(json.decode(response.body));
      } else {
        throw Exception('Không thể tạo bài viết: ${response.statusCode}');
      }
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Lỗi khi tạo bài viết: $e');
    }
  }

  /// Đóng client khi không dùng nữa (tránh memory leak)
  void dispose() {
    _client.close();
  }
}
