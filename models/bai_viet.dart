/// Model BaiViet (Post) - đại diện cho một bài viết từ API.
///
/// Mapping với JSON response từ https://jsonplaceholder.typicode.com/posts
class BaiViet {
  /// ID của người dùng tạo bài viết
  final int userId;

  /// ID duy nhất của bài viết
  final int id;

  /// Tiêu đề bài viết
  final String title;

  /// Nội dung chi tiết bài viết
  final String body;

  /// Constructor đầy đủ
  BaiViet({
    required this.userId,
    required this.id,
    required this.title,
    required this.body,
  });

  /// Factory constructor để parse JSON thành object BaiViet
  /// [json] - Map chứa dữ liệu JSON từ API
  factory BaiViet.fromJson(Map<String, dynamic> json) {
    return BaiViet(
      userId: json['userId'] as int,
      id: json['id'] as int,
      title: json['title'] as String,
      body: json['body'] as String,
    );
  }

  /// Chuyển đổi object thành Map (hữu ích khi POST dữ liệu)
  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'id': id,
      'title': title,
      'body': body,
    };
  }

  @override
  String toString() {
    return 'BaiViet{id: $id, userId: $userId, title: $title}';
  }
}
