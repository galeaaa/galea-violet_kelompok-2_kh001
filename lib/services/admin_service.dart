import 'dart:convert';

import 'package:http/http.dart' as http;

import '../constants/nim_constants.dart';
import '../models/admin.dart';
import 'local_json_store.dart';

/// Service operasi Admin (getAdmins, getAdmin, deleteAdmin) dengan persistensi lokal admins_2104.json.
class AdminService {
  AdminService._();

  static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  static const String adminsEndpoint = '$baseUrl/users';
  static const String localFileName = 'admins_${NimConstants.adminId}.json';
  static const Duration _timeout = Duration(milliseconds: 1500);

  static Admin _defaultNimAdmin() => const Admin(
        id: NimConstants.adminId,
        name: NimConstants.defaultAdminName,
        email: NimConstants.defaultAdminEmail,
        department: NimConstants.defaultAdminDepartment,
      );

  static List<Map<String, dynamic>> _offlineSeed() => [
        _defaultNimAdmin().toJson(),
        const Admin(
          id: 2001,
          name: 'Leanne Graham',
          email: 'Sincere@april.biz',
          department: 'Romaguera-Crona',
        ).toJson(),
        const Admin(
          id: 2002,
          name: 'Ervin Howell',
          email: 'Shanna@melissa.tv',
          department: 'Deckow-Crist',
        ).toJson(),
        const Admin(
          id: 2003,
          name: 'Clementine Bauch',
          email: 'Nathan@yesenia.net',
          department: 'Romaguera-Jacobson',
        ).toJson(),
        const Admin(
          id: 2004,
          name: 'Patricia Lebsack',
          email: 'Julianne.OConner@kory.org',
          department: 'Robel-Corkery',
        ).toJson(),
        const Admin(
          id: 2005,
          name: 'Chelsey Dietrich',
          email: 'Lucio_Hettinger@annie.ca',
          department: 'Keebler LLC',
        ).toJson(),
      ];

  static Future<List<Map<String, dynamic>>> _ensureSeeded() async {
    var admins = await LocalJsonStore.readList(localFileName);
    if (admins.isNotEmpty) return admins;

    try {
      final response =
          await http.get(Uri.parse(adminsEndpoint)).timeout(_timeout);
      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        if (decoded is List) {
          admins = [
            _defaultNimAdmin().toJson(),
            ...decoded.whereType<Map<String, dynamic>>().map((e) {
              final admin = Admin.fromJson(e);
              return admin.copyWith(id: 2000 + admin.id).toJson();
            }),
          ];
          await LocalJsonStore.writeList(localFileName, admins);
          return admins;
        }
      }
    } catch (_) {}

    admins = _offlineSeed();
    await LocalJsonStore.writeList(localFileName, admins);
    return admins;
  }

  /// Mengambil seluruh daftar Admin (GET).
  static Future<List<Admin>> getAdmins({bool forceRefresh = false}) async {
    if (forceRefresh) {
      try {
        final response =
            await http.get(Uri.parse(adminsEndpoint)).timeout(_timeout);
        if (response.statusCode == 200) {
          final existing = await LocalJsonStore.readList(localFileName);
          final nimAdmin = existing.firstWhere(
            (e) => LocalJsonStore.parseId(e['id']) == NimConstants.adminId,
            orElse: () => _defaultNimAdmin().toJson(),
          );
          final decoded = jsonDecode(response.body);
          if (decoded is List) {
            final admins = [
              nimAdmin,
              ...decoded.whereType<Map<String, dynamic>>().map((e) {
                final admin = Admin.fromJson(e);
                return admin.copyWith(id: 2000 + admin.id).toJson();
              }),
            ];
            await LocalJsonStore.writeList(localFileName, admins);
          }
        }
      } catch (_) {}
    }

    final list = await _ensureSeeded();
    return list.map(Admin.fromJson).toList();
  }

  /// Mengambil detail satu Admin berdasarkan ID (GET /users/{id}).
  static Future<Admin?> getAdmin(int id) async {
    try {
      await http.get(Uri.parse('$adminsEndpoint/$id')).timeout(_timeout);
    } catch (_) {}

    final list = await _ensureSeeded();
    final idx = list.indexWhere((e) => LocalJsonStore.parseId(e['id']) == id);
    if (idx != -1) {
      return Admin.fromJson(list[idx]);
    }
    return null;
  }

  /// Menghapus Admin berdasarkan ID (DELETE /users/{id}) dari endpoint mock dan admins_2104.json.
  static Future<bool> deleteAdmin(int id) async {
    try {
      await http.delete(Uri.parse('$adminsEndpoint/$id')).timeout(_timeout);
    } catch (_) {}

    final admins = await _ensureSeeded();
    final idx = admins.indexWhere((e) => LocalJsonStore.parseId(e['id']) == id);
    if (idx == -1) return false;
    admins.removeAt(idx);
    await LocalJsonStore.writeList(localFileName, admins);
    return true;
  }
}
