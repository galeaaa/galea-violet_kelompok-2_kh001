import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';
import '../widgets/accent_card.dart';

/// Halaman detail User dengan Sliver Gradient Header (Deep Indigo), PUT, PATCH, dan Zona Hapus.
class UserDetailScreen extends StatefulWidget {
  final User user;

  const UserDetailScreen({super.key, required this.user});

  @override
  State<UserDetailScreen> createState() => _UserDetailScreenState();
}

class _UserDetailScreenState extends State<UserDetailScreen> {
  static const Color _indigo = Color(0xFF3949AB);
  late User _user;
  bool _busy = false;
  bool _changed = false;

  @override
  void initState() {
    super.initState();
    _user = widget.user;
  }

  Future<void> _handleEditPut() async {
    final l10n = AppLocalizations.of(context)!;
    final nameCtrl = TextEditingController(text: _user.name);
    final emailCtrl = TextEditingController(text: _user.email);
    final formKey = GlobalKey<FormState>();

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.editUserTitle),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: nameCtrl,
                decoration: InputDecoration(labelText: l10n.nameLabel),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? l10n.fieldRequired : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: emailCtrl,
                decoration: InputDecoration(labelText: l10n.emailLabel),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? l10n.fieldRequired : null,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancelButton),
          ),
          FilledButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                Navigator.pop(ctx, true);
              }
            },
            child: Text(l10n.saveButton),
          ),
        ],
      ),
    );

    if (saved != true || !mounted) return;
    setState(() => _busy = true);
    final updated = await ApiService.updateUser(
      _user.id,
      nameCtrl.text.trim(),
      emailCtrl.text.trim(),
    );
    if (!mounted) return;
    setState(() {
      _busy = false;
      if (updated != null) {
        _user = updated;
        _changed = true;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.userUpdatedSuccess(_user.id))),
    );
  }

  Future<void> _handlePatchFlutterDev() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _busy = true);
    final patched = await ApiService.patchUser(
      _user.id,
      appendFlutterDeveloper: true,
    );
    if (!mounted) return;
    setState(() {
      _busy = false;
      if (patched != null) {
        _user = patched;
        _changed = true;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.userPatchedSuccess(_user.id))),
    );
  }

  Future<void> _handleDelete() async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDeleteConfirmDialog(
      context: context,
      message: l10n.confirmDeleteUserMessage(_user.id),
    );
    if (!confirmed || !mounted) return;

    setState(() => _busy = true);
    final deleted = await ApiService.deleteUser(_user.id);
    if (!mounted) return;
    setState(() => _busy = false);

    if (deleted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.userDeletedSuccess(_user.id))),
      );
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final initial = _user.name.isNotEmpty ? _user.name[0].toUpperCase() : 'U';

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) Navigator.pop(context, _changed);
      },
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 200,
              pinned: true,
              backgroundColor: _indigo,
              foregroundColor: Colors.white,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context, _changed),
              ),
              title: Text(l10n.userProfileTitle),
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF283593), Color(0xFF5C6BC0)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: SafeArea(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 28),
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: Colors.white,
                          child: Text(
                            initial,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: _indigo,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Text(
                            _user.name,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Chip(
                          label: Text(
                            'ID #${_user.id}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            ),
                          ),
                          backgroundColor: Colors.white24,
                          side: BorderSide.none,
                          visualDensity: VisualDensity.compact,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: SliverList.list(
                children: [
                  if (_busy) const LinearProgressIndicator(),
                  Card(
                    child: Column(
                      children: [
                        ListTile(
                          leading: const Icon(Icons.email_outlined, color: _indigo),
                          title: Text(l10n.emailLabel),
                          subtitle: Text(_user.email),
                        ),
                        const Divider(height: 1),
                        ListTile(
                          leading:
                              const Icon(Icons.location_city, color: _indigo),
                          title: Text(l10n.cityLabel),
                          subtitle: Text(_user.city),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton.icon(
                          style: FilledButton.styleFrom(backgroundColor: _indigo),
                          onPressed: _busy ? null : _handleEditPut,
                          icon: const Icon(Icons.edit),
                          label: Text(l10n.editPutButton),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton.tonalIcon(
                          onPressed: _busy ? null : _handlePatchFlutterDev,
                          icon: const Icon(Icons.auto_fix_high),
                          label: Text(l10n.patchDevButton),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Card(
                    color: Colors.red.shade50,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(color: Colors.red.shade200),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            l10n.dangerZoneTitle,
                            style: TextStyle(
                              color: Colors.red.shade800,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          FilledButton.icon(
                            style: FilledButton.styleFrom(
                              backgroundColor: Colors.red.shade600,
                            ),
                            onPressed: _busy ? null : _handleDelete,
                            icon: const Icon(Icons.delete_forever),
                            label: Text(l10n.deleteUserButton(_user.id)),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
