import 'package:flutter/material.dart';
import '../dich_vu/api_dich_vu.dart';
import '../mo_hinh/bai_viet.dart';

class DanhSachBaiVietScreen extends StatelessWidget {
  DanhSachBaiVietScreen({super.key});

  final ApiDichVu api = ApiDichVu();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab 8 - API List'),
      ),
      body: FutureBuilder<List<BaiViet>>(
        future: api.layDanhSachBaiViet(),
        builder: (context, snapshot) {
          // Loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // Error
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Something went wrong'),
                    const SizedBox(height: 8),
                    Text(snapshot.error.toString(), textAlign: TextAlign.center),
                  ],
                ),
              ),
            );
          }


          // Data
          final list = snapshot.data!;
          return ListView.builder(
            itemCount: list.length,
            itemBuilder: (context, index) {
              return ListTile(
                leading: Text(list[index].id.toString()),
                title: Text(list[index].title),
              );
            },
          );
        },
      ),
    );
  }
}
