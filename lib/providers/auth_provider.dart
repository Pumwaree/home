import 'package:flutter/material.dart';

class AuthProvider with ChangeNotifier {
  String? _email;

  // 🔹 เก็บรายชื่อผู้ใช้ที่สมัครไว้ในหน่วยความจำ
  final Map<String, String> _registeredUsers = {};

  bool get isLoggedIn => _email != null;
  String get userEmail => _email ?? '';

  // ฟังก์ชันสมัครสมาชิก
  void register(String email, String password) {
    if (_registeredUsers.containsKey(email)) {
      throw Exception("อีเมลนี้ถูกใช้สมัครแล้ว");
    }
    if (email.isEmpty || password.isEmpty) {
      throw Exception("กรุณากรอกข้อมูลให้ครบ");
    }

    _registeredUsers[email] = password;
    _email = email; // สมัครแล้วล็อกอินทันที
    notifyListeners();
  }

  // ฟังก์ชันเข้าสู่ระบบ
  void login(String email, String password) {
    if (!_registeredUsers.containsKey(email)) {
      throw Exception("ไม่พบบัญชีนี้ กรุณาสมัครสมาชิกก่อน");
    }
    if (_registeredUsers[email] != password) {
      throw Exception("รหัสผ่านไม่ถูกต้อง");
    }

    _email = email;
    notifyListeners();
  }

  // ออกจากระบบ
  void logout() {
    _email = null;
    notifyListeners();
  }
}
