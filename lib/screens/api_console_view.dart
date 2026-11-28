import 'dart:convert';

import 'package:flutter/material.dart';

import '../constants/nim_constants.dart';
import '../l10n/app_localizations.dart';
import '../services/admin_service.dart';
import '../services/api_service.dart';

/// Konsol REST API bergaya Postman dengan Dark Terminal JSON Viewer.
class ApiConsoleView extends StatefulWidget {
  final VoidCallback onDataChanged;

  const ApiConsoleView({super.key, required this.onDataChanged});

  @override
  State<ApiConsoleView> createState() => _ApiConsoleViewState();
}

class _ApiConsoleViewState extends State<ApiConsoleView> {
  String _target = 'user'; // 'user' | 'admin'
  String _method = 'GET';
  bool _appendFlutterDev = true;
  bool _loading = false;
  int? _statusCode;
  String _endpointPreview = '${ApiService.usersEndpoint}/${NimConstants.userId}';
  String _jsonOutput = '{\n  "status": "Ready"\n}';

  final _idCtrl = TextEditingController(text: '${NimConstants.userId}');
  final _nameCtrl = TextEditingController(text: 'Galea Violet');
  final _emailCtrl = TextEditingController(text: 'galea.20240801104@esaunggul.ac.id');
  final _cityCtrl = TextEditingController(text: NimConstants.defaultUserCity);

  @override
  void dispose() {
    _idCtrl.dispose();
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _cityCtrl.dispose();
    super.dispose();
  }

  List<String> get _availableMethods => _target == 'user'
      ? const ['GET', 'POST', 'PUT', 'PATCH', 'DELETE']
      : const ['GET', 'DELETE'];

  void _switchTarget(String target) {
    setState(() {
      _target = target;
      if (!_availableMethods.contains(_method)) {
        _method = 'GET';
      }
      _idCtrl.text =
          target == 'user' ? '${NimConstants.userId}' : '${NimConstants.adminId}';
      _updateEndpointPreview();
    });
  }

  void _updateEndpointPreview() {
    final id = int.tryParse(_idCtrl.text.trim());
    final base = _target == 'user'
        ? ApiService.usersEndpoint
        : AdminService.adminsEndpoint;
    _endpointPreview =
        (_method == 'POST' || id == null) ? base : '$base/$id';
  }

  Future<void> _execute() async {
    setState(() {
      _loading = true;
      _updateEndpointPreview();
    });

    final id = int.tryParse(_idCtrl.text.trim()) ??
        (_target == 'user' ? NimConstants.userId : NimConstants.adminId);
    const encoder = JsonEncoder.withIndent('  ');

    try {
      if (_target == 'user') {
        switch (_method) {
          case 'GET':
            final user = await ApiService.getUser(id);
            _statusCode = user != null ? 200 : 404;
            _jsonOutput = encoder.convert(
              user?.toJson() ?? {'error': 'User #$id not found'},
            );
          case 'POST':
            final created = await ApiService.createUser(
              _nameCtrl.text.trim(),
              _emailCtrl.text.trim(),
              id: id,
              city: _cityCtrl.text.trim(),
            );
            _statusCode = 201;
            _jsonOutput = encoder.convert(created.toJson());
          case 'PUT':
            final updated = await ApiService.updateUser(
              id,
              _nameCtrl.text.trim(),
              _emailCtrl.text.trim(),
              city: _cityCtrl.text.trim(),
            );
            _statusCode = updated != null ? 200 : 404;
            _jsonOutput = encoder.convert(
              updated?.toJson() ?? {'error': 'User #$id not found'},
            );
          case 'PATCH':
            final patched = await ApiService.patchUser(
              id,
              name: _nameCtrl.text.trim().isEmpty ? null : _nameCtrl.text.trim(),
              appendFlutterDeveloper: _appendFlutterDev,
            );
            _statusCode = patched != null ? 200 : 404;
            _jsonOutput = encoder.convert(
              patched?.toJson() ?? {'error': 'User #$id not found'},
            );
          case 'DELETE':
            final ok = await ApiService.deleteUser(id);
            _statusCode = ok ? 200 : 404;
            _jsonOutput = encoder.convert({'deleted': ok, 'id': id});
        }
      } else {
        switch (_method) {
          case 'GET':
            final admin = await AdminService.getAdmin(id);
            _statusCode = admin != null ? 200 : 404;
            _jsonOutput = encoder.convert(
              admin?.toJson() ?? {'error': 'Admin #$id not found'},
            );
          case 'DELETE':
            final ok = await AdminService.deleteAdmin(id);
            _statusCode = ok ? 200 : 404;
            _jsonOutput = encoder.convert({'deleted': ok, 'id': id});
        }
      }
      widget.onDataChanged();
    } catch (e) {
      _statusCode = 500;
      _jsonOutput = encoder.convert({'error': e.toString()});
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final showBodyFields =
        _target == 'user' && (_method == 'POST' || _method == 'PUT' || _method == 'PATCH');

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.targetLabel,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                SegmentedButton<String>(
                  segments: [
                    ButtonSegment(
                      value: 'user',
                      label: Text(l10n.tabUsers),
                      icon: const Icon(Icons.person),
                    ),
                    ButtonSegment(
                      value: 'admin',
                      label: Text(l10n.tabAdmin),
                      icon: const Icon(Icons.admin_panel_settings),
                    ),
                  ],
                  selected: {_target},
                  onSelectionChanged: (s) => _switchTarget(s.first),
                ),
                const SizedBox(height: 14),
                Text(
                  l10n.methodLabel,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: _availableMethods.map((m) {
                    final selected = m == _method;
                    return ChoiceChip(
                      label: Text(
                        m,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: selected ? Colors.white : null,
                        ),
                      ),
                      selected: selected,
                      selectedColor: _methodColor(m),
                      onSelected: (_) {
                        setState(() {
                          _method = m;
                          _updateEndpointPreview();
                        });
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 12),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Text(
                    '$_method $_endpointPreview',
                    style: const TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 12,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _idCtrl,
                  keyboardType: TextInputType.number,
                  onChanged: (_) => setState(_updateEndpointPreview),
                  decoration: InputDecoration(
                    labelText: l10n.idLabel,
                    border: const OutlineInputBorder(),
                    isDense: true,
                  ),
                ),
                if (showBodyFields) ...[
                  const SizedBox(height: 10),
                  TextField(
                    controller: _nameCtrl,
                    decoration: InputDecoration(
                      labelText: l10n.nameLabel,
                      border: const OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                  if (_method != 'PATCH') ...[
                    const SizedBox(height: 10),
                    TextField(
                      controller: _emailCtrl,
                      decoration: InputDecoration(
                        labelText: l10n.emailLabel,
                        border: const OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _cityCtrl,
                      decoration: InputDecoration(
                        labelText: l10n.cityLabel,
                        border: const OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                  ],
                  if (_method == 'PATCH')
                    CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(l10n.appendFlutterDevLabel),
                      value: _appendFlutterDev,
                      onChanged: (v) =>
                          setState(() => _appendFlutterDev = v ?? true),
                    ),
                ],
                const SizedBox(height: 14),
                FilledButton.icon(
                  onPressed: _loading ? null : _execute,
                  icon: _loading
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.play_arrow),
                  label: Text(l10n.executeRequestButton),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFF0F172A),
            borderRadius: BorderRadius.circular(14),
          ),
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l10n.responseViewerTitle,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                  if (_statusCode != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: (_statusCode! < 400
                                ? Colors.green
                                : Colors.red)
                            .withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        'HTTP $_statusCode',
                        style: TextStyle(
                          color: _statusCode! < 400
                              ? Colors.greenAccent
                              : Colors.redAccent,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 10),
              SelectableText(
                _jsonOutput,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  color: Color(0xFF34D399),
                  fontSize: 12.5,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Color _methodColor(String method) {
    switch (method) {
      case 'GET':
        return Colors.indigo;
      case 'POST':
        return Colors.green.shade700;
      case 'PUT':
        return Colors.blue.shade700;
      case 'PATCH':
        return Colors.amber.shade800;
      case 'DELETE':
        return Colors.red.shade700;
      default:
        return Colors.indigo;
    }
  }
}
