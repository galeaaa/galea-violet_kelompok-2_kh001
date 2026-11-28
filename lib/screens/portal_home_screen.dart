import 'package:flutter/material.dart';

import '../constants/nim_constants.dart';
import '../l10n/app_localizations.dart';
import '../models/admin.dart';
import '../models/user_model.dart';
import '../services/admin_service.dart';
import '../services/api_service.dart';
import '../widgets/accent_card.dart';
import 'admin_detail_screen.dart';
import 'api_console_view.dart';
import 'user_detail_screen.dart';

/// Halaman utama Portal Kampus dengan BottomNavigationBar 3 tab (Pengguna, Admin, API Lab).
class PortalHomeScreen extends StatefulWidget {
  final Locale locale;
  final VoidCallback onToggleLocale;

  const PortalHomeScreen({
    super.key,
    required this.locale,
    required this.onToggleLocale,
  });

  @override
  State<PortalHomeScreen> createState() => _PortalHomeScreenState();
}

class _PortalHomeScreenState extends State<PortalHomeScreen> {
  static const Color _indigo = Color(0xFF3949AB);
  static const Color _amber = Color(0xFFD97706);

  int _tabIndex = 0;
  bool _loadingUsers = true;
  bool _loadingAdmins = true;

  List<User> _users = [];
  List<Admin> _admins = [];
  String _userQuery = '';
  String _adminQuery = '';

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  Future<void> _loadAll({bool forceRefresh = false}) async {
    await Future.wait([
      _loadUsers(forceRefresh: forceRefresh),
      _loadAdmins(forceRefresh: forceRefresh),
    ]);
  }

  Future<void> _loadUsers({bool forceRefresh = false}) async {
    setState(() => _loadingUsers = true);
    final users = await ApiService.getUsers(forceRefresh: forceRefresh);
    if (!mounted) return;
    setState(() {
      _users = users;
      _loadingUsers = false;
    });
  }

  Future<void> _loadAdmins({bool forceRefresh = false}) async {
    setState(() => _loadingAdmins = true);
    final admins = await AdminService.getAdmins(forceRefresh: forceRefresh);
    if (!mounted) return;
    setState(() {
      _admins = admins;
      _loadingAdmins = false;
    });
  }

  List<User> get _filteredUsers {
    if (_userQuery.isEmpty) return _users;
    final q = _userQuery.toLowerCase();
    return _users
        .where((u) =>
            u.name.toLowerCase().contains(q) ||
            u.email.toLowerCase().contains(q) ||
            u.city.toLowerCase().contains(q) ||
            u.id.toString().contains(q))
        .toList();
  }

  List<Admin> get _filteredAdmins {
    if (_adminQuery.isEmpty) return _admins;
    final q = _adminQuery.toLowerCase();
    return _admins
        .where((a) =>
            a.name.toLowerCase().contains(q) ||
            a.email.toLowerCase().contains(q) ||
            a.department.toLowerCase().contains(q) ||
            a.id.toString().contains(q))
        .toList();
  }

  Future<void> _openUserDetail(User user) async {
    final changed = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => UserDetailScreen(user: user)),
    );
    if (changed == true) {
      await _loadUsers();
    }
  }

  Future<void> _openAdminDetail(Admin admin) async {
    final changed = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => AdminDetailScreen(admin: admin)),
    );
    if (changed == true) {
      await _loadAdmins();
    }
  }

  Future<void> _openNimUser() async {
    final l10n = AppLocalizations.of(context)!;
    final user = await ApiService.getUser(NimConstants.userId);
    if (!mounted) return;
    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.notFoundMessage(NimConstants.userId))),
      );
      return;
    }
    await _openUserDetail(user);
  }

  Future<void> _openNimAdmin() async {
    final l10n = AppLocalizations.of(context)!;
    final admin = await AdminService.getAdmin(NimConstants.adminId);
    if (!mounted) return;
    if (admin == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.notFoundMessage(NimConstants.adminId))),
      );
      return;
    }
    await _openAdminDetail(admin);
  }

  Future<void> _deleteAdminFromList(Admin admin) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDeleteConfirmDialog(
      context: context,
      message: l10n.confirmDeleteAdminMessage(admin.id),
    );
    if (!confirmed || !mounted) return;
    final deleted = await AdminService.deleteAdmin(admin.id);
    if (!mounted) return;
    if (deleted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.adminDeletedSuccess(admin.id))),
      );
      await _loadAdmins();
    }
  }

  Future<void> _showAddUserSheet() async {
    final l10n = AppLocalizations.of(context)!;
    final formKey = GlobalKey<FormState>();
    final idCtrl = TextEditingController(text: '${NimConstants.userId}');
    final nameCtrl = TextEditingController(text: NimConstants.defaultUserName);
    final emailCtrl =
        TextEditingController(text: NimConstants.defaultUserEmail);
    final cityCtrl = TextEditingController(text: NimConstants.defaultUserCity);

    final created = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 20,
          bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
        ),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.addUserTitle(NimConstants.userId),
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: idCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: l10n.idLabel),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? l10n.fieldRequired : null,
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: nameCtrl,
                decoration: InputDecoration(labelText: l10n.nameLabel),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? l10n.fieldRequired : null,
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: emailCtrl,
                decoration: InputDecoration(labelText: l10n.emailLabel),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? l10n.fieldRequired : null,
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: cityCtrl,
                decoration: InputDecoration(labelText: l10n.cityLabel),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? l10n.fieldRequired : null,
              ),
              const SizedBox(height: 16),
              FilledButton(
                style: FilledButton.styleFrom(backgroundColor: _indigo),
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    Navigator.pop(ctx, true);
                  }
                },
                child: Text(l10n.saveButton),
              ),
            ],
          ),
        ),
      ),
    );

    if (created != true || !mounted) return;
    final id = int.tryParse(idCtrl.text.trim()) ?? NimConstants.userId;
    await ApiService.createUser(
      nameCtrl.text.trim(),
      emailCtrl.text.trim(),
      id: id,
      city: cityCtrl.text.trim(),
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.userCreatedSuccess(id))),
    );
    await _loadUsers();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final activeColor = _tabIndex == 1 ? _amber : _indigo;
    final titles = [
      l10n.appTitle,
      l10n.adminAppTitle,
      l10n.apiConsoleTitle,
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(titles[_tabIndex]),
        backgroundColor: activeColor,
        foregroundColor: Colors.white,
        actions: [
          LanguageToggleButton(
            locale: widget.locale,
            onToggle: widget.onToggleLocale,
          ),
          if (_tabIndex != 2)
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () => _tabIndex == 0
                  ? _loadUsers(forceRefresh: true)
                  : _loadAdmins(forceRefresh: true),
            ),
        ],
      ),
      body: IndexedStack(
        index: _tabIndex,
        children: [
          _buildUsersTab(l10n),
          _buildAdminsTab(l10n),
          ApiConsoleView(onDataChanged: _loadAll),
        ],
      ),
      floatingActionButton: _tabIndex == 0
          ? FloatingActionButton(
              backgroundColor: _indigo,
              foregroundColor: Colors.white,
              onPressed: _showAddUserSheet,
              child: const Icon(Icons.add),
            )
          : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tabIndex,
        indicatorColor: activeColor.withValues(alpha: 0.18),
        onDestinationSelected: (idx) => setState(() => _tabIndex = idx),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.people_outline),
            selectedIcon: const Icon(Icons.people, color: _indigo),
            label: l10n.tabUsers,
          ),
          NavigationDestination(
            icon: const Icon(Icons.admin_panel_settings_outlined),
            selectedIcon:
                const Icon(Icons.admin_panel_settings, color: _amber),
            label: l10n.tabAdmin,
          ),
          NavigationDestination(
            icon: const Icon(Icons.terminal_outlined),
            selectedIcon: const Icon(Icons.terminal, color: _indigo),
            label: l10n.tabApiLab,
          ),
        ],
      ),
    );
  }

  Widget _buildUsersTab(AppLocalizations l10n) {
    final items = _filteredUsers;
    return Column(
      children: [
        _SearchHeader(
          hint: l10n.searchUserHint,
          countLabel: l10n.dataCount(items.length),
          chipLabel: l10n.viewIdChip(NimConstants.userId),
          accentColor: _indigo,
          onQueryChanged: (v) => setState(() => _userQuery = v),
          onChipTap: _openNimUser,
        ),
        Expanded(
          child: _loadingUsers
              ? const Center(child: CircularProgressIndicator())
              : items.isEmpty
                  ? Center(child: Text(l10n.emptyListMessage))
                  : ListView.builder(
                      itemCount: items.length,
                      itemBuilder: (_, i) {
                        final user = items[i];
                        return LeftAccentCard(
                          accentColor: _indigo,
                          id: user.id,
                          title: user.name,
                          subtitle: user.email,
                          meta: user.city,
                          metaIcon: Icons.location_on_outlined,
                          onTap: () => _openUserDetail(user),
                          trailing: const Icon(Icons.chevron_right),
                        );
                      },
                    ),
        ),
      ],
    );
  }

  Widget _buildAdminsTab(AppLocalizations l10n) {
    final items = _filteredAdmins;
    return Column(
      children: [
        _SearchHeader(
          hint: l10n.searchAdminHint,
          countLabel: l10n.dataCount(items.length),
          chipLabel: l10n.viewIdChip(NimConstants.adminId),
          accentColor: _amber,
          onQueryChanged: (v) => setState(() => _adminQuery = v),
          onChipTap: _openNimAdmin,
        ),
        Expanded(
          child: _loadingAdmins
              ? const Center(child: CircularProgressIndicator())
              : items.isEmpty
                  ? Center(child: Text(l10n.emptyListMessage))
                  : ListView.builder(
                      itemCount: items.length,
                      itemBuilder: (_, i) {
                        final admin = items[i];
                        return LeftAccentCard(
                          accentColor: _amber,
                          id: admin.id,
                          title: admin.name,
                          subtitle: admin.email,
                          meta: admin.department,
                          metaIcon: Icons.business_outlined,
                          onTap: () => _openAdminDetail(admin),
                          trailing: IconButton(
                            icon: Icon(
                              Icons.delete_outline,
                              color: Colors.red.shade400,
                            ),
                            onPressed: () => _deleteAdminFromList(admin),
                          ),
                        );
                      },
                    ),
        ),
      ],
    );
  }
}

class _SearchHeader extends StatelessWidget {
  final String hint;
  final String countLabel;
  final String chipLabel;
  final Color accentColor;
  final ValueChanged<String> onQueryChanged;
  final VoidCallback onChipTap;

  const _SearchHeader({
    required this.hint,
    required this.countLabel,
    required this.chipLabel,
    required this.accentColor,
    required this.onQueryChanged,
    required this.onChipTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
      child: Column(
        children: [
          TextField(
            onChanged: onQueryChanged,
            decoration: InputDecoration(
              hintText: hint,
              prefixIcon: const Icon(Icons.search),
              isDense: true,
              filled: true,
              fillColor: Colors.grey.shade100,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Chip(
                label: Text(
                  countLabel,
                  style: const TextStyle(fontSize: 12),
                ),
                visualDensity: VisualDensity.compact,
              ),
              const SizedBox(width: 8),
              ActionChip(
                avatar: Icon(Icons.person_search, size: 16, color: accentColor),
                label: Text(
                  chipLabel,
                  style: TextStyle(
                    fontSize: 12,
                    color: accentColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                onPressed: onChipTap,
                visualDensity: VisualDensity.compact,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
