import 'dart:io';
import 'package:path_provider/path_provider.dart';

Future<File> _getSignFile() async {
  final dir = await getApplicationSupportDirectory();
  final file = File('${dir.path}/sign_file.txt');

  if (!await file.exists()) {
    await file.create(recursive: true);
  }
  return file;
}


Future<void> save(String username, String password, String department) async {
  final file = await _getSignFile();

  List<String> lines = [];
  if (await file.exists()) {
    lines = await file.readAsLines();
  }

  bool updated = false;

  for (int i = 0; i < lines.length; i++) {
    final line = lines[i];
    if (line.trim().isEmpty) continue;

    if (line.contains('username_$username')) {

      lines[i] = 'username_$username, password_$password, department_$department';
      updated = true;
      break;
    }
  }


  if (!updated) {
    lines.add('username_$username, password_$password, department_$department');
  }

  await file.writeAsString(lines.join('\n'));
}


Future<Map<String, String>?> checkValue(
    String username, String password) async {
  final file = await _getSignFile();

  if (!await file.exists()) {
    return null;
  }

  final lines = await file.readAsLines();

  for (final line in lines) {
    final trimmed = line.trim();
    if (trimmed.isEmpty) continue;

    final parts = trimmed.split(',');
    String? storedUsername;
    String? storedPassword;
    String? storedDepartment;

    for (final p in parts) {
      final item = p.trim();
      if (item.startsWith('username_')) {
        storedUsername = item.substring('username_'.length);
      } else if (item.startsWith('password_')) {
        storedPassword = item.substring('password_'.length);
      } else if (item.startsWith('department_')) {
        storedDepartment = item.substring('department_'.length);
      }
    }

    if (storedUsername == username && storedPassword == password) {
      return {
        'username': storedUsername ?? '',
        'password': storedPassword ?? '',
        'department': storedDepartment ?? '',
      };
    }
  }

  return null;
}
