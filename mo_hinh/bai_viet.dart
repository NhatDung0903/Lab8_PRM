class BaiViet {
  final int id;
  final int userId;
  final String title;
  final String body;

  BaiViet({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
  });

  factory BaiViet.fromJson(Map<String, dynamic> json) {
    return BaiViet(
      id: json['id'],
      userId: json['userId'],
      title: json['title'],
      body: json['body'],
    );
  }
}
