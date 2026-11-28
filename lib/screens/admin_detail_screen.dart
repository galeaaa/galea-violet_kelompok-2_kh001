import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/admin.dart';
import '../services/admin_service.dart';
import '../widgets/accent_card.dart';

/// Halaman detail Admin dengan Sliver Gradient Header (Warm Amber) dan kartu Zona Hapus.
class AdminDetailScreen extends StatefulWidget {
  final Admin admin;

  const AdminDetailScreen({super.key, required this.admin});

  @override
  State<AdminDetailScreen> createState() => _AdminDetailScreenState();
}

class _AdminDetailScreenState extends State<AdminDetailScreen> {
  static const Color _amber = Color(0xFFD97706);
  bool _busy = false;

  Future<void> _handleDelete() async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDeleteConfirmDialog(
      context: context,
      message: l10n.confirmDeleteAdminMessage(widget.admin.id),
    );
    if (!confirmed || !mounted) return;

    setState(() => _busy = true);
    final deleted = await AdminService.deleteAdmin(widget.admin.id);
    if (!mounted) return;
    setState(() => _busy = false);

    if (deleted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.adminDeletedSuccess(widget.admin.id))),
      );
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final admin = widget.admin;
    final initial = admin.name.isNotEmpty ? admin.name[0].toUpperCase() : 'A';

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            backgroundColor: _amber,
            foregroundColor: Colors.white,
            title: Text(l10n.adminProfileTitle),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFB45309), Color(0xFFF59E0B)],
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
                            color: _amber,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          admin.name,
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
                          'ID #${admin.id}',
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
                        leading:
                            const Icon(Icons.email_outlined, color: _amber),
                        title: Text(l10n.emailLabel),
                        subtitle: Text(admin.email),
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading:
                            const Icon(Icons.business_center, color: _amber),
                        title: Text(l10n.departmentLabel),
                        subtitle: Text(admin.department),
                      ),
                    ],
                  ),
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
                          label: Text(l10n.deleteAdminButton(admin.id)),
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
    );
  }
}
