import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_id.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('id'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Campus Portal'**
  String get appTitle;

  /// No description provided for @adminAppTitle.
  ///
  /// In en, this message translates to:
  /// **'Admin • Campus Portal'**
  String get adminAppTitle;

  /// No description provided for @apiConsoleTitle.
  ///
  /// In en, this message translates to:
  /// **'REST API Console'**
  String get apiConsoleTitle;

  /// No description provided for @tabUsers.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get tabUsers;

  /// No description provided for @tabAdmin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get tabAdmin;

  /// No description provided for @tabApiLab.
  ///
  /// In en, this message translates to:
  /// **'API Lab'**
  String get tabApiLab;

  /// No description provided for @searchUserHint.
  ///
  /// In en, this message translates to:
  /// **'Search users by name, email, or city...'**
  String get searchUserHint;

  /// No description provided for @searchAdminHint.
  ///
  /// In en, this message translates to:
  /// **'Search admins by name, department, or...'**
  String get searchAdminHint;

  /// No description provided for @dataCount.
  ///
  /// In en, this message translates to:
  /// **'{count} items'**
  String dataCount(int count);

  /// No description provided for @viewIdChip.
  ///
  /// In en, this message translates to:
  /// **'View #{id}'**
  String viewIdChip(int id);

  /// No description provided for @userProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'User Profile'**
  String get userProfileTitle;

  /// No description provided for @adminProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Admin Profile'**
  String get adminProfileTitle;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @cityLabel.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get cityLabel;

  /// No description provided for @departmentLabel.
  ///
  /// In en, this message translates to:
  /// **'Department'**
  String get departmentLabel;

  /// No description provided for @nameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get nameLabel;

  /// No description provided for @idLabel.
  ///
  /// In en, this message translates to:
  /// **'ID'**
  String get idLabel;

  /// No description provided for @addUserTitle.
  ///
  /// In en, this message translates to:
  /// **'Add User (#{id})'**
  String addUserTitle(int id);

  /// No description provided for @editUserTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit User (PUT)'**
  String get editUserTitle;

  /// No description provided for @saveButton.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveButton;

  /// No description provided for @cancelButton.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelButton;

  /// No description provided for @deleteButton.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteButton;

  /// No description provided for @editPutButton.
  ///
  /// In en, this message translates to:
  /// **'Edit (PUT)'**
  String get editPutButton;

  /// No description provided for @patchDevButton.
  ///
  /// In en, this message translates to:
  /// **'PATCH (+Dev)'**
  String get patchDevButton;

  /// No description provided for @dangerZoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Danger Zone'**
  String get dangerZoneTitle;

  /// No description provided for @deleteUserButton.
  ///
  /// In en, this message translates to:
  /// **'Delete User (#{id})'**
  String deleteUserButton(int id);

  /// No description provided for @deleteAdminButton.
  ///
  /// In en, this message translates to:
  /// **'Delete Admin (#{id})'**
  String deleteAdminButton(int id);

  /// No description provided for @confirmDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm Delete'**
  String get confirmDeleteTitle;

  /// No description provided for @confirmDeleteUserMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete user #{id}?'**
  String confirmDeleteUserMessage(int id);

  /// No description provided for @confirmDeleteAdminMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete admin #{id}?'**
  String confirmDeleteAdminMessage(int id);

  /// No description provided for @userCreatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'User #{id} successfully created'**
  String userCreatedSuccess(int id);

  /// No description provided for @userUpdatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'User #{id} successfully updated'**
  String userUpdatedSuccess(int id);

  /// No description provided for @userPatchedSuccess.
  ///
  /// In en, this message translates to:
  /// **'User #{id} updated with \'- Flutter Developer\''**
  String userPatchedSuccess(int id);

  /// No description provided for @userDeletedSuccess.
  ///
  /// In en, this message translates to:
  /// **'User #{id} successfully deleted'**
  String userDeletedSuccess(int id);

  /// No description provided for @adminDeletedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Admin #{id} successfully deleted'**
  String adminDeletedSuccess(int id);

  /// No description provided for @notFoundMessage.
  ///
  /// In en, this message translates to:
  /// **'Data #{id} not found'**
  String notFoundMessage(int id);

  /// No description provided for @targetLabel.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get targetLabel;

  /// No description provided for @methodLabel.
  ///
  /// In en, this message translates to:
  /// **'HTTP Method'**
  String get methodLabel;

  /// No description provided for @executeRequestButton.
  ///
  /// In en, this message translates to:
  /// **'Execute Request'**
  String get executeRequestButton;

  /// No description provided for @responseViewerTitle.
  ///
  /// In en, this message translates to:
  /// **'JSON Response'**
  String get responseViewerTitle;

  /// No description provided for @appendFlutterDevLabel.
  ///
  /// In en, this message translates to:
  /// **'Append \'- Flutter Developer\''**
  String get appendFlutterDevLabel;

  /// No description provided for @emptyListMessage.
  ///
  /// In en, this message translates to:
  /// **'No data found'**
  String get emptyListMessage;

  /// No description provided for @fieldRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get fieldRequired;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'id'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'id':
      return AppLocalizationsId();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
