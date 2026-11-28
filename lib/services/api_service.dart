import 'dart:convert';

import 'package:http/http.dart' as http;

import '../constants/nim_constants.dart';
import '../models/user_model.dart';
import 'local_json_store.dart';

/// Service CRUD User (GET, POST, PUT, PATCH, DELETE) dengan persistensi lokal users_1104.json.
class ApiService {
  ApiService._();

  static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  static const String usersEndpoint = '$baseUrl/users';
  static const String localFileName = 'users_${NimConstants.userId}.json';
  static const Duration _timeout = Duration(milliseconds: 1500);

  static User _defaultNimUser() => const User(
        id: NimConstants.userId,
        name: NimConstants.defaultUserName,
        email: NimConstants.defaultUserEmail,
        city: NimConstants.defaultUserCity,
      );

  static List<Map<String, dynamic>> _offlineSeed() => [
        _defaultNimUser().toJson(),
        const User(
          id: 1,
          name: 'Leanne Graham',
          email: 'Sincere@april.biz',
          city: 'Gwenborough',
        ).toJson(),
        const User(
          id: 2,
          name: 'Ervin Howell',
          email: 'Shanna@melissa.tv',
          city: 'Wisokyburgh',
        ).toJson(),
        const User(
          id: 3,
          name: 'Clementine Bauch',
          email: 'Nathan@yesenia.net',
          city: 'McKenziehaven',
        ).toJson(),
      ];

  static Future<List<Map<String, dynamic>>> _ensureSeeded() async {
    var users = await LocalJsonStore.readList(localFileName);
    if (users.isNotEmpty) return users;

    try {
      final response = await http.get(Uri.parse(usersEndpoint)).timeout(_timeout);
      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        if (decoded is List) {
          users = [
            _defaultNimUser().toJson(),
            ...decoded
                .whereType<Map<String, dynamic>>()
                .map((e) => User.fromJson(e).toJson()),
          ];
          await LocalJsonStore.writeList(localFileName, users);
          return users;
        }
      }
    } catch (_) {}

    users = _offlineSeed();
    await LocalJsonStore.writeList(localFileName, users);
    return users;
  }

  /// Mengambil seluruh daftar User (GET).
  static Future<List<User>> getUsers({bool forceRefresh = false}) async {
    if (forceRefresh) {
      try {
        final response =
            await http.get(Uri.parse(usersEndpoint)).timeout(_timeout);
        if (response.statusCode == 200) {
          final existing = await LocalJsonStore.readList(localFileName);
          final nimUser = existing.firstWhere(
            (e) => LocalJsonStore.parseId(e['id']) == NimConstants.userId,
            orElse: () => _defaultNimUser().toJson(),
          );
          final decoded = jsonDecode(response.body);
          if (decoded is List) {
            final users = [
              nimUser,
              ...decoded
                  .whereType<Map<String, dynamic>>()
                  .map((e) => User.fromJson(e).toJson()),
            ];
            await LocalJsonStore.writeList(localFileName, users);
          }
        }
      } catch (_) {}
    }

    final list = await _ensureSeeded();
    return list.map(User.fromJson).toList();
  }

  /// Mengambil profil tunggal User berdasarkan ID (GET /users/{id}).
  static Future<User?> getUser(int id) async {
    try {
      await http.get(Uri.parse('$usersEndpoint/$id')).timeout(_timeout);
    } catch (_) {}

    final list = await _ensureSeeded();
    final idx = list.indexWhere((e) => LocalJsonStore.parseId(e['id']) == id);
    if (idx != -1) {
      return User.fromJson(list[idx]);
    }
    return null;
  }

  /// Membuat atau menyimpan User baru (POST /users) ke users_1104.json.
  static Future<User> createUser(
    String name,
    String email, {
    int id = NimConstants.userId,
    String city = NimConstants.defaultUserCity,
  }) async {
    final newUser = User(id: id, name: name, email: email, city: city);
    try {
      await http
          .post(
            Uri.parse(usersEndpoint),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(newUser.toJson()),
          )
          .timeout(_timeout);
    } catch (_) {}

    final list = await _ensureSeeded();
    final idx = list.indexWhere((e) => LocalJsonStore.parseId(e['id']) == id);
    if (idx != -1) {
      list[idx] = newUser.toJson();
    } else {
      list.insert(0, newUser.toJson());
    }
    await LocalJsonStore.writeList(localFileName, list);
    return newUser;
  }

  /// Mengganti seluruh field name dan email User (PUT /users/{id}).
  static Future<User?> updateUser(
    int id,
    String name,
    String email, {
    String? city,
  }) async {
    final list = await _ensureSeeded();
    final idx = list.indexWhere((e) => LocalJsonStore.parseId(e['id']) == id);
    if (idx == -1) return null;

    final current = User.fromJson(list[idx]);
    final updated = current.copyWith(
      name: name,
      email: email,
      city: city ?? current.city,
    );

    try {
      await http
          .put(
            Uri.parse('$usersEndpoint/$id'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(updated.toJson()),
          )
          .timeout(_timeout);
    } catch (_) {}

    list[idx] = updated.toJson();
    await LocalJsonStore.writeList(localFileName, list);
    return updated;
  }

  /// Memperbarui sebagian data User (PATCH /users/{id}), mendukung akhiran '- Flutter Developer' secara idempoten.
  static Future<User?> patchUser(
    int id, {
    String? name,
    String? email,
    String? city,
    bool appendFlutterDeveloper = false,
  }) async {
    final list = await _ensureSeeded();
    final idx = list.indexWhere((e) => LocalJsonStore.parseId(e['id']) == id);
    if (idx == -1) return null;

    final current = User.fromJson(list[idx]);
    var updatedName = name ?? current.name;
    if (appendFlutterDeveloper && !updatedName.endsWith('- Flutter Developer')) {
      updatedName = '$updatedName${NimConstants.flutterDeveloperSuffix}';
    }

    try {
      await http
          .patch(
            Uri.parse('$usersEndpoint/$id'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'name': updatedName}),
          )
          .timeout(_timeout);
    } catch (_) {}

    final updated = current.copyWith(
      name: updatedName,
      email: email ?? current.email,
      city: city ?? current.city,
    );
    list[idx] = updated.toJson();
    await LocalJsonStore.writeList(localFileName, list);
    return updated;
  }

  /// Menghapus data User berdasarkan ID (DELETE /users/{id}).
  static Future<bool> deleteUser(int id) async {
    try {
      await http.delete(Uri.parse('$usersEndpoint/$id')).timeout(_timeout);
    } catch (_) {}

    final list = await _ensureSeeded();
    final idx = list.indexWhere((e) => LocalJsonStore.parseId(e['id']) == id);
    if (idx == -1) return false;
    list.removeAt(idx);
    await LocalJsonStore.writeList(localFileName, list);
    return true;
  }
}
