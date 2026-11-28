import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:praktikum_mobile_kh001/constants/nim_constants.dart';
import 'package:praktikum_mobile_kh001/models/admin.dart';
import 'package:praktikum_mobile_kh001/models/user_model.dart';
import 'package:praktikum_mobile_kh001/services/admin_service.dart';
import 'package:praktikum_mobile_kh001/services/api_service.dart';
import 'package:praktikum_mobile_kh001/services/local_json_store.dart';

void main() {
  late Directory tempDir;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('portal_kampus_test_');
    LocalJsonStore.directoryOverride = tempDir;
  });

  tearDown(() async {
    LocalJsonStore.directoryOverride = null;
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  test('NimConstants dan parsing Model User & Admin', () {
    expect(NimConstants.nim, '20240801104');
    expect(NimConstants.userId, 1104);
    expect(NimConstants.adminId, 2104);

    final user = User.fromJson({
      'id': 1104,
      'name': 'Galea Violet',
      'email': 'galea@esaunggul.ac.id',
      'address': {'city': 'Jakarta'},
    });
    expect(user.id, 1104);
    expect(user.city, 'Jakarta');

    final admin = Admin.fromJson({
      'id': '2104',
      'name': 'Admin NIM 20240801104',
      'email': 'admin@esaunggul.ac.id',
      'company': {'name': 'Teknik Informatika'},
    });
    expect(admin.id, 2104);
    expect(admin.department, 'Teknik Informatika');
  });

  test('ApiService CRUD lengkap untuk User ID 1104', () async {
    final created = await ApiService.createUser(
      'Galea Violet',
      'galea@esaunggul.ac.id',
      id: NimConstants.userId,
      city: 'Jakarta',
    );
    expect(created.id, 1104);

    final fetched = await ApiService.getUser(1104);
    expect(fetched?.name, 'Galea Violet');

    final updated = await ApiService.updateUser(
      1104,
      'GALEA VIOLET',
      'galea.baru@esaunggul.ac.id',
    );
    expect(updated?.name, 'GALEA VIOLET');
    expect(updated?.email, 'galea.baru@esaunggul.ac.id');

    final patched1 =
        await ApiService.patchUser(1104, appendFlutterDeveloper: true);
    expect(patched1?.name, 'GALEA VIOLET - Flutter Developer');

    // Idempoten: tidak menduplikasi akhiran '- Flutter Developer'
    final patched2 =
        await ApiService.patchUser(1104, appendFlutterDeveloper: true);
    expect(patched2?.name, 'GALEA VIOLET - Flutter Developer');

    final deleted = await ApiService.deleteUser(1104);
    expect(deleted, isTrue);
    expect(await ApiService.getUser(1104), isNull);
  });

  test('AdminService getAdmins, getAdmin(2104), dan deleteAdmin(2104)',
      () async {
    final admins = await AdminService.getAdmins();
    expect(admins.any((a) => a.id == 2104), isTrue);

    final admin = await AdminService.getAdmin(2104);
    expect(admin, isNotNull);
    expect(admin?.department, 'Teknik Informatika');

    final deleted = await AdminService.deleteAdmin(2104);
    expect(deleted, isTrue);
    expect(await AdminService.getAdmin(2104), isNull);
  });
}
