// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Campus Portal';

  @override
  String get adminAppTitle => 'Admin • Campus Portal';

  @override
  String get apiConsoleTitle => 'REST API Console';

  @override
  String get tabUsers => 'Users';

  @override
  String get tabAdmin => 'Admin';

  @override
  String get tabApiLab => 'API Lab';

  @override
  String get searchUserHint => 'Search users by name, email, or city...';

  @override
  String get searchAdminHint => 'Search admins by name, department, or...';

  @override
  String dataCount(int count) {
    return '$count items';
  }

  @override
  String viewIdChip(int id) {
    return 'View #$id';
  }

  @override
  String get userProfileTitle => 'User Profile';

  @override
  String get adminProfileTitle => 'Admin Profile';

  @override
  String get emailLabel => 'Email';

  @override
  String get cityLabel => 'City';

  @override
  String get departmentLabel => 'Department';

  @override
  String get nameLabel => 'Full Name';

  @override
  String get idLabel => 'ID';

  @override
  String addUserTitle(int id) {
    return 'Add User (#$id)';
  }

  @override
  String get editUserTitle => 'Edit User (PUT)';

  @override
  String get saveButton => 'Save';

  @override
  String get cancelButton => 'Cancel';

  @override
  String get deleteButton => 'Delete';

  @override
  String get editPutButton => 'Edit (PUT)';

  @override
  String get patchDevButton => 'PATCH (+Dev)';

  @override
  String get dangerZoneTitle => 'Danger Zone';

  @override
  String deleteUserButton(int id) {
    return 'Delete User (#$id)';
  }

  @override
  String deleteAdminButton(int id) {
    return 'Delete Admin (#$id)';
  }

  @override
  String get confirmDeleteTitle => 'Confirm Delete';

  @override
  String confirmDeleteUserMessage(int id) {
    return 'Are you sure you want to delete user #$id?';
  }

  @override
  String confirmDeleteAdminMessage(int id) {
    return 'Are you sure you want to delete admin #$id?';
  }

  @override
  String userCreatedSuccess(int id) {
    return 'User #$id successfully created';
  }

  @override
  String userUpdatedSuccess(int id) {
    return 'User #$id successfully updated';
  }

  @override
  String userPatchedSuccess(int id) {
    return 'User #$id updated with \'- Flutter Developer\'';
  }

  @override
  String userDeletedSuccess(int id) {
    return 'User #$id successfully deleted';
  }

  @override
  String adminDeletedSuccess(int id) {
    return 'Admin #$id successfully deleted';
  }

  @override
  String notFoundMessage(int id) {
    return 'Data #$id not found';
  }

  @override
  String get targetLabel => 'Target';

  @override
  String get methodLabel => 'HTTP Method';

  @override
  String get executeRequestButton => 'Execute Request';

  @override
  String get responseViewerTitle => 'JSON Response';

  @override
  String get appendFlutterDevLabel => 'Append \'- Flutter Developer\'';

  @override
  String get emptyListMessage => 'No data found';

  @override
  String get fieldRequired => 'This field is required';
}
