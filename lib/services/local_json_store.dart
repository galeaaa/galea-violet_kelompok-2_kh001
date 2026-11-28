import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

/// Helper penyimpanan file JSON lokal untuk mode hybrid online/offline.
class LocalJsonStore {
  LocalJsonStore._();

  /// Opsional override direktori (berguna untuk isolasi unit test).
  static Directory? directoryOverride;

  static Future<Directory> _resolveDirectory() async {
    if (directoryOverride != null) return directoryOverride!;
    try {
      return await getApplicationDocumentsDirectory();
    } on MissingPluginException {
      return Directory.systemTemp;
    } on PlatformException {
      return Directory.systemTemp;
    }
  }

  static Future<File> _getFile(String fileName) async {
    final dir = await _resolveDirectory();
    return File('${dir.path}${Platform.pathSeparator}$fileName');
  }

  static int parseId(dynamic value) {
    if (value is int) return value;
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  static Future<List<Map<String, dynamic>>> readList(String fileName) async {
    try {
      final file = await _getFile(fileName);
      if (!await file.exists()) return [];
      final raw = await file.readAsString();
      if (raw.trim().isEmpty) return [];
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded
            .whereType<Map>()
            .map((e) => Map<String, dynamic>.from(e))
            .toList();
      }
      return [];
    } catch (_) {
      return [];
    }
  }

  static Future<void> writeList(
    String fileName,
    List<Map<String, dynamic>> items,
  ) async {
    final file = await _getFile(fileName);
    await file.writeAsString(jsonEncode(items));
  }
}
