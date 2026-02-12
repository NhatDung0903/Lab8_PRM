import 'package:flutter/material.dart';
import '../models/bai_viet.dart';
import '../services/dich_vu_api.dart';

/// Màn hình chính hiển thị danh sách bài viết từ API
/// Sử dụng FutureBuilder để xử lý async state (loading, error, success)

class ManHinhDanhSach extends StatefulWidget {
  const ManHinhDanhSach({super.key});

  @override
  State<ManHinhDanhSach> createState() => _ManHinhDanhSachState();
}

class _ManHinhDanhSachState extends State<ManHinhDanhSach> {
  /// Service để gọi API
  final DichVuApi _dichVuApi = DichVuApi();

  /// Future chứa danh sách bài viết
  late Future<List<BaiViet>> _futureDanhSachBaiViet;

  @override
  void initState() {
    super.initState();
    // Khởi tạo Future khi widget được tạo
    _futureDanhSachBaiViet = _dichVuApi.layDanhSachBaiViet();
  }

  @override
  void dispose() {
    // Đóng HTTP client khi widget bị hủy
    _dichVuApi.dispose();
    super.dispose();
  }

  /// Hàm retry - gọi lại API khi có lỗi
  void _taiLai() {
    setState(() {
      _futureDanhSachBaiViet = _dichVuApi.layDanhSachBaiViet();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab 8 - API List'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          // Nút refresh trên AppBar
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _taiLai,
            tooltip: 'Tải lại',
          ),
        ],
      ),
      body: FutureBuilder<List<BaiViet>>(
        future: _futureDanhSachBaiViet,
        builder: (context, snapshot) {
          // === TRẠNG THÁI LOADING ===
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text(
                    'Loading...',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          // === TRẠNG THÁI ERROR ===
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 64,
                      color: Colors.red,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Something went wrong.',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${snapshot.error}',
                      style: const TextStyle(color: Colors.grey),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(
                      onPressed: _taiLai,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Retry'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          // === TRẠNG THÁI SUCCESS ===
          if (snapshot.hasData) {
            final danhSachBaiViet = snapshot.data!;

            // Kiểm tra data rỗng
            if (danhSachBaiViet.isEmpty) {
              return const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.inbox_outlined,
                      size: 64,
                      color: Colors.grey,
                    ),
                    SizedBox(height: 16),
                    Text(
                      'No data found.',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              );
            }

            // Hiển thị danh sách bằng ListView.builder
            return ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: danhSachBaiViet.length,
              itemBuilder: (context, index) {
                final baiViet = danhSachBaiViet[index];
                return _buildCardBaiViet(baiViet);
              },
            );
          }

          // Fallback - không có data
          return const Center(
            child: Text('Không có dữ liệu'),
          );
        },
      ),
    );
  }

  /// Widget hiển thị một bài viết dạng Card
  Widget _buildCardBaiViet(BaiViet baiViet) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      elevation: 2,
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: CircleAvatar(
          backgroundColor: Theme.of(context).colorScheme.primary,
          child: Text(
            '${baiViet.id}',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text(
          baiViet.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            baiViet.body,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Colors.grey),
          ),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () => _hienThiChiTiet(baiViet),
      ),
    );
  }

  /// Hiển thị dialog chi tiết bài viết khi tap
  void _hienThiChiTiet(BaiViet baiViet) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Post #${baiViet.id}'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                baiViet.title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const Divider(height: 24),
              Text(
                baiViet.body,
                style: const TextStyle(height: 1.5),
              ),
              const SizedBox(height: 16),
              Text(
                'User ID: ${baiViet.userId}',
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Đóng'),
          ),
        ],
      ),
    );
  }
}
