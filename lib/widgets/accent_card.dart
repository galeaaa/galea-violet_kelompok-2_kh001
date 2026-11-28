import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';

/// Custom Left-Accent Card sesuai desain Material 3 Portal Kampus.
class LeftAccentCard extends StatelessWidget {
  final Color accentColor;
  final int id;
  final String title;
  final String subtitle;
  final String meta;
  final IconData metaIcon;
  final VoidCallback onTap;
  final Widget? trailing;

  const LeftAccentCard({
    super.key,
    required this.accentColor,
    required this.id,
    required this.title,
    required this.subtitle,
    required this.meta,
    required this.metaIcon,
    required this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            border: Border(
              left: BorderSide(color: accentColor, width: 5),
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '#$id',
                  style: TextStyle(
                    color: accentColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontSize: 12.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(metaIcon, size: 14, color: accentColor),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            meta,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              if (trailing != null) trailing!,
            ],
          ),
        ),
      ),
    );
  }
}

/// Tombol toggle bahasa 1-klik (ID / EN) pada AppBar.
class LanguageToggleButton extends StatelessWidget {
  final Locale locale;
  final VoidCallback onToggle;

  const LanguageToggleButton({
    super.key,
    required this.locale,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final code = locale.languageCode.toUpperCase();
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ActionChip(
        avatar: const Icon(Icons.translate, size: 16),
        label: Text(
          code,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
        ),
        onPressed: onToggle,
        visualDensity: VisualDensity.compact,
      ),
    );
  }
}

/// Dialog konfirmasi hapus terlokalisasi yang dipakai ulang untuk User & Admin.
Future<bool> showDeleteConfirmDialog({
  required BuildContext context,
  required String message,
}) async {
  final l10n = AppLocalizations.of(context)!;
  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(l10n.confirmDeleteTitle),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: Text(l10n.cancelButton),
        ),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: Colors.red.shade600),
          onPressed: () => Navigator.pop(ctx, true),
          child: Text(l10n.deleteButton),
        ),
      ],
    ),
  );
  return result ?? false;
}
