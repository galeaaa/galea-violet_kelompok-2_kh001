// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Portal Kampus';

  @override
  String get adminAppTitle => 'Admin • Portal Kampus';

  @override
  String get apiConsoleTitle => 'Konsol REST API';

  @override
  String get tabUsers => 'Pengguna';

  @override
  String get tabAdmin => 'Admin';

  @override
  String get tabApiLab => 'API Lab';

  @override
  String get searchUserHint =>
      'Cari pengguna berdasarkan nama, email, atau kota...';

  @override
  String get searchAdminHint =>
      'Cari admin berdasarkan nama, departemen, atau...';

  @override
  String dataCount(int count) {
    return '$count data';
  }

  @override
  String viewIdChip(int id) {
    return 'Lihat #$id';
  }

  @override
  String get userProfileTitle => 'Profil Pengguna';

  @override
  String get adminProfileTitle => 'Profil Admin';

  @override
  String get emailLabel => 'Email';

  @override
  String get cityLabel => 'Kota';

  @override
  String get departmentLabel => 'Departemen';

  @override
  String get nameLabel => 'Nama Lengkap';

  @override
  String get idLabel => 'ID';

  @override
  String addUserTitle(int id) {
    return 'Tambah Pengguna (#$id)';
  }

  @override
  String get editUserTitle => 'Edit Pengguna (PUT)';

  @override
  String get saveButton => 'Simpan';

  @override
  String get cancelButton => 'Batal';

  @override
  String get deleteButton => 'Hapus';

  @override
  String get editPutButton => 'Edit (PUT)';

  @override
  String get patchDevButton => 'PATCH (+Dev)';

  @override
  String get dangerZoneTitle => 'Zona Hapus';

  @override
  String deleteUserButton(int id) {
    return 'Hapus Pengguna (#$id)';
  }

  @override
  String deleteAdminButton(int id) {
    return 'Hapus Admin (#$id)';
  }

  @override
  String get confirmDeleteTitle => 'Konfirmasi Hapus';

  @override
  String confirmDeleteUserMessage(int id) {
    return 'Yakin ingin menghapus pengguna #$id?';
  }

  @override
  String confirmDeleteAdminMessage(int id) {
    return 'Yakin ingin menghapus admin #$id?';
  }

  @override
  String userCreatedSuccess(int id) {
    return 'Pengguna #$id berhasil ditambahkan';
  }

  @override
  String userUpdatedSuccess(int id) {
    return 'Pengguna #$id berhasil diperbarui';
  }

  @override
  String userPatchedSuccess(int id) {
    return 'Pengguna #$id diperbarui dengan \'- Flutter Developer\'';
  }

  @override
  String userDeletedSuccess(int id) {
    return 'Pengguna #$id berhasil dihapus';
  }

  @override
  String adminDeletedSuccess(int id) {
    return 'Admin #$id berhasil dihapus';
  }

  @override
  String notFoundMessage(int id) {
    return 'Data #$id tidak ditemukan';
  }

  @override
  String get targetLabel => 'Target';

  @override
  String get methodLabel => 'Metode HTTP';

  @override
  String get executeRequestButton => 'Jalankan Request';

  @override
  String get responseViewerTitle => 'Respons JSON';

  @override
  String get appendFlutterDevLabel => 'Tambah \'- Flutter Developer\'';

  @override
  String get emptyListMessage => 'Tidak ada data';

  @override
  String get fieldRequired => 'Field wajib diisi';
}
