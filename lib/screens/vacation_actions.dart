import 'dart:convert';

import 'package:flutter/material.dart';

import '../api/anna_api.dart';
import '../l10n/app_localizations.dart';

/// Marks a vacation period (both days included). When the server reports
/// bookings on those days, asks first. Returns false if the user backs out.
Future<bool> saveVacation(
  BuildContext context, {
  required AnnaApi api,
  required Object employeeId,
  required DateTime from,
  required DateTime to,
}) async {
  try {
    await api.setEmployeeVacationDay(employeeId, date: from, dateTo: to);
    return true;
  } on AnnaApiException catch (error) {
    if (error.statusCode != 409 || !context.mounted) rethrow;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => _VacationConflictsDialog(
        conflicts: _conflictLines(error.body),
      ),
    );
    if (confirmed != true) return false;
    await api.setEmployeeVacationDay(
      employeeId,
      date: from,
      dateTo: to,
      confirm: true,
    );
    return true;
  }
}

List<String> _conflictLines(String? body) {
  try {
    final data = jsonDecode(body ?? '');
    final conflicts = data is Map ? data['conflicts'] : null;
    if (conflicts is! List) return const [];
    return [
      for (final item in conflicts.whereType<Map>())
        '${_shortDateTime('${item['start_at'] ?? ''}')} · ${item['client_name'] ?? ''}',
    ];
  } on FormatException {
    return const [];
  }
}

/// '2027-01-02T10:30' -> '02.01 10:30'
String _shortDateTime(String value) {
  if (value.length < 16) return value;
  return '${value.substring(8, 10)}.${value.substring(5, 7)} '
      '${value.substring(11, 16)}';
}

class _VacationConflictsDialog extends StatelessWidget {
  const _VacationConflictsDialog({required this.conflicts});

  final List<String> conflicts;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(t.isRussian
          ? 'В эти дни есть записи: ${conflicts.length}'
          : 'Hay reservas en esos días: ${conflicts.length}'),
      content: SingleChildScrollView(
        child: Text(
          '${conflicts.join('\n')}\n\n'
          '${t.isRussian ? 'Записи останутся, их нужно перенести вручную. Новых записей на эти дни не будет.' : 'Las reservas se mantienen y hay que moverlas a mano. No se podrán crear reservas nuevas esos días.'}',
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(t.tr('Cancelar')),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: Text(t.isRussian ? 'Всё равно отметить' : 'Marcar igualmente'),
        ),
      ],
    );
  }
}
