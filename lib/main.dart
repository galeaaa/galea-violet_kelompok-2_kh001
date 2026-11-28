import 'package:flutter/material.dart';

import 'l10n/app_localizations.dart';
import 'screens/portal_home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const PortalKampusApp());
}

/// Aplikasi Portal Kampus Flutter (NIM 20240801104) dengan dukungan Material 3 dan l10n (ID/EN).
class PortalKampusApp extends StatefulWidget {
  const PortalKampusApp({super.key});

  @override
  State<PortalKampusApp> createState() => _PortalKampusAppState();
}

class _PortalKampusAppState extends State<PortalKampusApp> {
  Locale _locale = const Locale('id');

  void _toggleLocale() {
    setState(() {
      _locale =
          _locale.languageCode == 'id' ? const Locale('en') : const Locale('id');
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Portal Kampus',
      debugShowCheckedModeBanner: false,
      locale: _locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF3949AB),
        ),
      ),
      home: PortalHomeScreen(
        locale: _locale,
        onToggleLocale: _toggleLocale,
      ),
    );
  }
}
