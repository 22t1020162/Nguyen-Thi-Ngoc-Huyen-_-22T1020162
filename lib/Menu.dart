import 'package:flutter/material.dart';
import 'package:ktgk/DSDiaDiem.dart';
import 'package:url_launcher/url_launcher.dart';

import 'DNhap.dart';
import 'DuLich.dart';
import 'DSLopHoc.dart';
import 'ManHinhDiDong.dart';
import 'MauSac.dart';
import 'DemSo.dart';
import 'Dky.dart';
import 'Login_Profile.dart';
import 'DSSanPham.dart';
import 'Main_BaiBao.dart';
import 'BoDemThoiGian.dart';

class HomeMenu extends StatelessWidget {
  const HomeMenu({super.key});

  final String githubUrl = '';

  Future<void> _openGitHub() async {
    if (githubUrl.isEmpty) return;
    final uri = Uri.parse(githubUrl);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Không mở được $githubUrl');
    }
  }

  // ===== DANH SÁCH MENU =====
  List<_MenuItem> get menus => [
        _MenuItem('Bài 1 - Hoang mạc Sahara', Icons.star, const MyHomePlace()),
        _MenuItem('Bài 2 - Danh sách nhóm lớp', Icons.menu, const MyPlace()),
        _MenuItem('Bài 3 - Welcome, Charlie', Icons.place, const Manhinhdidong()),
        _MenuItem('Bài 4 - Danh sách khu nghỉ dưỡng', Icons.hotel, const HotelListPage()),
        _MenuItem('Bài 5 - Ứng dụng đổi màu', Icons.palette, const ChangeColorApp()),
        _MenuItem('Bài 6 - Ứng dụng đếm số', Icons.exposure, const CounterApp()),
        _MenuItem('Bài 7 - Bộ đếm thời gian', Icons.timer, const RunTime()),
        _MenuItem('Bài 8 - Form đăng ký', Icons.app_registration, const FormDangKy()),
        _MenuItem('Bài 9 - Form đăng nhập', Icons.login, const FormDangNhap()),
        _MenuItem('Bài 10 - Danh sách sản phẩm', Icons.sell, const MyProduct()),
        _MenuItem('Bài 11 - Bài báo (API)', Icons.newspaper, const NewsApp()),
        _MenuItem('Bài 12 - Login (API) & Profile', Icons.lock_open, const LoginProfile()),
      ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text(
          'Trang chủ - Bài tập Flutter',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),

      // ===== MENU HIỂN THỊ TRỰC TIẾP =====
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: menus.length,
        itemBuilder: (context, index) {
          final item = menus[index];
          return Card(
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.blueAccent.withOpacity(0.1),
                child: Icon(item.icon, color: Colors.blueAccent),
              ),
              title: Text(
                item.title,
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 14),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => item.page),
                );
              },
            ),
          );
        },
      ),

      // ===== NÚT GITHUB (NẾU CẦN) =====
      floatingActionButton: githubUrl.isEmpty
          ? null
          : FloatingActionButton(
              backgroundColor: Colors.black,
              onPressed: _openGitHub,
              child: const Icon(Icons.code),
            ),
    );
  }
}

// ===== MODEL MENU =====
class _MenuItem {
  final String title;
  final IconData icon;
  final Widget page;

  _MenuItem(this.title, this.icon, this.page);
}
