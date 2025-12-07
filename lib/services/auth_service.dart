import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

class AuthService {
  // الحصول على مسار ملف البيانات
  Future<String> get _localPath async {
    final directory = await getApplicationSupportDirectory();
    return directory.path;
  }

  Future<File> get _localFile async {
    final path = await _localPath;
    return File('$path/sign_file.txt');
  }

  // دالة checkValue - للتحقق من بيانات تسجيل الدخول
  Future<bool> checkValue(String username, String password) async {
    try {
      final file = await _localFile;

      // التحقق من وجود الملف
      if (!await file.exists()) {
        return false;
      }

      // قراءة محتوى الملف
      String contents = await file.readAsString();
      List<String> lines = contents.split('\n');

      // البحث عن المستخدم
      for (String line in lines) {
        if (line.trim().isEmpty) continue;

        // تحليل السطر
        Map<String, String> userData = _parseLine(line);

        if (userData['username'] == username &&
            userData['password'] == password) {
          return true;
        }
      }

      return false;
    } catch (e) {
      debugPrint('Error checking value: $e');
      return false;
    }
  }

  // دالة save - لحفظ مستخدم جديد
  Future<bool> save(String username, String password, String department) async {
    try {
      final file = await _localFile;

      // التحقق من عدم وجود المستخدم مسبقاً
      if (await file.exists()) {
        String contents = await file.readAsString();
        List<String> lines = contents.split('\n');

        for (String line in lines) {
          if (line.trim().isEmpty) continue;
          Map<String, String> userData = _parseLine(line);

          if (userData['username'] == username) {
            return false; // المستخدم موجود بالفعل
          }
        }
      }

      // تنسيق البيانات بالصيغة المطلوبة
      String newUser =
          'username_$username, password_$password, department_$department\n';

      // إضافة المستخدم الجديد للملف
      await file.writeAsString(newUser, mode: FileMode.append);

      return true;
    } catch (e) {
      debugPrint('Error saving user: $e');
      return false;
    }
  }

  // دالة مساعدة لتحليل السطر
  Map<String, String> _parseLine(String line) {
    Map<String, String> result = {};

    List<String> parts = line.split(',');
    for (String part in parts) {
      part = part.trim();
      if (part.contains('_')) {
        List<String> keyValue = part.split('_');
        if (keyValue.length >= 2) {
          String key = keyValue[0];
          String value = keyValue.sublist(1).join('_');
          result[key] = value;
        }
      }
    }

    return result;
  }

  // دالة للحصول على معلومات المستخدم
  Future<Map<String, String>?> getUserInfo(String username) async {
    try {
      final file = await _localFile;

      if (!await file.exists()) {
        return null;
      }

      String contents = await file.readAsString();
      List<String> lines = contents.split('\n');

      for (String line in lines) {
        if (line.trim().isEmpty) continue;

        Map<String, String> userData = _parseLine(line);

        if (userData['username'] == username) {
          return userData;
        }
      }

      return null;
    } catch (e) {
      debugPrint('Error getting user info: $e');
      return null;
    }
  }
}
