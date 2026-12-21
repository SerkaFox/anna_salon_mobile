import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../api/anna_api.dart';
import '../l10n/app_localizations.dart';
import '../models/api_record.dart';
import '../theme/app_theme.dart';
import 'api_cached_image.dart';
import 'photo_viewer.dart';
import 'shared.dart';

/// "Gastos": cash taken out of the register for purchases (bread at Eroski,
/// cleaning products...). Rendered inside the cashbox screen.
class CashExpensesSection extends StatelessWidget {
  const CashExpensesSection({
    required this.api,
    required this.cash,
    required this.canSeeTotals,
    required this.onChanged,
    super.key,
  });

  final AnnaApi api;
  final Map<String, dynamic> cash;
  final bool canSeeTotals;
  final VoidCallback onChanged;

  List<Map<String, dynamic>> get _expenses => cash['expenses'] is List
      ? List<Map<String, dynamic>>.from(
          (cash['expenses'] as List)
              .whereType<Map>()
              .map(Map<String, dynamic>.from),
        )
      : const <Map<String, dynamic>>[];

  List<Map<String, dynamic>> get _byPerson => cash['expenses_by_person'] is List
      ? List<Map<String, dynamic>>.from(
          (cash['expenses_by_person'] as List)
              .whereType<Map>()
              .map(Map<String, dynamic>.from),
        )
      : const <Map<String, dynamic>>[];

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final expenses = _expenses;
    final byPerson = _byPerson;
    final canAdd = cash['can_add_expense'] == true;
    final isRange = cash['is_range'] == true;
    return PanelCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.shopping_bag_outlined),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  t.isRussian ? 'Расходы из кассы' : 'Gastos de caja',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              if (canAdd)
                FilledButton.tonalIcon(
                  onPressed: () => _add(context),
                  icon: Icon(Icons.remove),
                  label: Text(t.isRussian ? 'Расход' : 'Gasto'),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              AnnaBadge(
                '${t.isRussian ? 'Расходы' : 'Gastos'}: −${cash['expenses_total'] ?? '0.00'} EUR',
              ),
              if (cash.containsKey('cash_to_deliver')) ...[
                AnnaBadge(
                  '${t.isRussian ? 'Наличные получено' : 'Efectivo cobrado'}: ${cash['cash_payments_total'] ?? '0.00'} EUR',
                ),
                AnnaBadge(
                  '${t.isRussian ? 'Наличные к сдаче' : 'Efectivo a entregar'}: ${cash['cash_to_deliver']} EUR',
                ),
              ],
            ],
          ),
          if (!canAdd && cash.containsKey('can_add_expense')) ...[
            const SizedBox(height: 8),
            Text(
              t.isRussian
                  ? 'Касса этого дня закрыта — расходы добавлять нельзя.'
                  : 'La caja de este dia esta cerrada: no se pueden anadir gastos.',
              style: TextStyle(color: AnnaColors.muted, fontSize: 13),
            ),
          ],
          if (!canSeeTotals) ...[
            const SizedBox(height: 6),
            Text(
              t.isRussian
                  ? 'Здесь видны только ваши расходы.'
                  : 'Aqui ves solo tus gastos.',
              style: TextStyle(color: AnnaColors.muted, fontSize: 13),
            ),
          ],
          const SizedBox(height: 12),
          if (expenses.isEmpty)
            EmptyState(t.isRussian
                ? 'Из кассы ничего не брали.'
                : 'No se ha sacado dinero de la caja.')
          else
            for (final expense in expenses) ...[
              _ExpenseTile(
                api: api,
                expense: expense,
                showDate: isRange,
                onDelete: expense['can_delete'] == true
                    ? () => _delete(context, expense)
                    : null,
              ),
              const SizedBox(height: 8),
            ],
          if (byPerson.length > 1 || (isRange && byPerson.isNotEmpty)) ...[
            const SizedBox(height: 6),
            Text(
              t.isRussian ? 'Кто сколько взял' : 'Gastos por persona',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 6),
            for (final row in byPerson)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 3),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${row['name']} · ${row['count']}',
                        style: TextStyle(color: AnnaColors.muted),
                      ),
                    ),
                    Text(
                      '−${row['total']} EUR',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
          ],
        ],
      ),
    );
  }

  Future<void> _add(BuildContext context) async {
    final t = AppLocalizations.of(context);
    final saved = await CashExpenseSheet.show(
      context,
      api: api,
      cash: cash,
      canChooseEmployee: canSeeTotals,
    );
    if (saved != true || !context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(t.isRussian ? 'Расход сохранён.' : 'Gasto guardado.'),
      ),
    );
    onChanged();
  }

  Future<void> _delete(
    BuildContext context,
    Map<String, dynamic> expense,
  ) async {
    final t = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(t.isRussian ? 'Удалить расход?' : '¿Eliminar gasto?'),
        content: Text('−${expense['amount']} EUR · ${expense['description']}'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(t.tr('Cancelar')),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(t.isRussian ? 'Удалить' : 'Eliminar'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    try {
      await api.deleteCashExpense(expense['id']);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(t.isRussian ? 'Расход удалён.' : 'Gasto eliminado.'),
        ),
      );
      onChanged();
    } on AnnaApiException catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(formatApiError(error))),
      );
    }
  }
}

class _ExpenseTile extends StatelessWidget {
  const _ExpenseTile({
    required this.api,
    required this.expense,
    required this.showDate,
    this.onDelete,
  });

  final AnnaApi api;
  final Map<String, dynamic> expense;
  final bool showDate;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final spentAt = DateTime.tryParse(expense['spent_at']?.toString() ?? '');
    final when = spentAt == null
        ? ''
        : DateFormat(showDate ? 'dd/MM HH:mm' : 'HH:mm').format(spentAt);
    final receiptUrl = expense['receipt_url']?.toString();
    final category = expense['category_label']?.toString() ?? '';
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: AnnaColors.line),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          if (receiptUrl != null && receiptUrl.isNotEmpty)
            InkWell(
              onTap: () => AnnaPhotoViewer.showNetwork(
                context,
                title: t.isRussian ? 'Чек' : 'Ticket',
                url: receiptUrl,
                api: api,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: ApiCachedImage(
                  api: api,
                  url: receiptUrl,
                  fit: BoxFit.cover,
                  width: 48,
                  height: 48,
                ),
              ),
            )
          else
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AnnaColors.bgSoft,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Icon(Icons.receipt_long_outlined, color: AnnaColors.muted),
            ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  expense['description']?.toString() ?? '',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 2),
                Text(
                  [
                    when,
                    expense['taken_by_name']?.toString() ?? '',
                    if (category.isNotEmpty) category,
                  ].where((part) => part.isNotEmpty).join(' · '),
                  style: TextStyle(color: AnnaColors.muted, fontSize: 13),
                ),
              ],
            ),
          ),
          Text(
            '−${expense['amount']} EUR',
            style: TextStyle(fontWeight: FontWeight.w800),
          ),
          if (onDelete != null)
            IconButton(
              tooltip: t.isRussian ? 'Удалить' : 'Eliminar',
              onPressed: onDelete,
              icon: Icon(Icons.delete_outline),
            ),
        ],
      ),
    );
  }
}

class CashExpenseSheet extends StatefulWidget {
  const CashExpenseSheet({
    required this.api,
    required this.cash,
    required this.canChooseEmployee,
    super.key,
  });

  final AnnaApi api;
  final Map<String, dynamic> cash;
  final bool canChooseEmployee;

  static Future<bool?> show(
    BuildContext context, {
    required AnnaApi api,
    required Map<String, dynamic> cash,
    required bool canChooseEmployee,
  }) {
    return showModalBottomSheet<bool>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: AnnaColors.bgSoft,
      builder: (context) => CashExpenseSheet(
        api: api,
        cash: cash,
        canChooseEmployee: canChooseEmployee,
      ),
    );
  }

  @override
  State<CashExpenseSheet> createState() => _CashExpenseSheetState();
}

class _CashExpenseSheetState extends State<CashExpenseSheet> {
  final _amount = TextEditingController();
  final _description = TextEditingController();
  final _imagePicker = ImagePicker();
  String _category = '';
  String _employeeId = '';
  XFile? _photo;
  bool _saving = false;
  String? _error;
  List<ApiRecord> _employees = const [];

  DateTime? get _expenseDate =>
      DateTime.tryParse(widget.cash['expense_date']?.toString() ?? '');

  List<Map<String, dynamic>> get _categories =>
      widget.cash['expense_category_choices'] is List
          ? List<Map<String, dynamic>>.from(
              (widget.cash['expense_category_choices'] as List)
                  .whereType<Map>()
                  .map(Map<String, dynamic>.from),
            )
          : const [
              {'value': 'compras', 'label': 'Compras'},
              {'value': 'limpieza', 'label': 'Limpieza'},
              {'value': 'material', 'label': 'Material'},
              {'value': 'otros', 'label': 'Otros'},
            ];

  @override
  void initState() {
    super.initState();
    if (widget.canChooseEmployee) _loadEmployees();
  }

  Future<void> _loadEmployees() async {
    try {
      final employees = await widget.api.employees();
      if (!mounted) return;
      setState(() {
        _employees = employees.items
            .where((item) => item.data['is_active'] != false)
            .toList();
      });
    } catch (_) {
      // The selector is optional: without the list the expense is on "me".
    }
  }

  @override
  void dispose() {
    _amount.dispose();
    _description.dispose();
    super.dispose();
  }

  String _categoryLabel(AppLocalizations t, Map<String, dynamic> item) {
    if (!t.isRussian) return item['label']?.toString() ?? '';
    return switch (item['value']) {
      'compras' => 'Покупки',
      'limpieza' => 'Уборка',
      'material' => 'Материалы',
      'otros' => 'Другое',
      _ => item['label']?.toString() ?? '',
    };
  }

  Future<void> _pickPhoto() async {
    final t = AppLocalizations.of(context);
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      backgroundColor: AnnaColors.bgSoft,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.photo_camera_outlined),
              title: Text(t.tr('Camara')),
              onTap: () => Navigator.pop(context, ImageSource.camera),
            ),
            ListTile(
              leading: Icon(Icons.photo_library_outlined),
              title: Text(t.tr('Galeria')),
              onTap: () => Navigator.pop(context, ImageSource.gallery),
            ),
          ],
        ),
      ),
    );
    if (source == null) return;
    final picked = await _imagePicker.pickImage(
      source: source,
      imageQuality: 75,
      maxWidth: 1800,
      maxHeight: 1800,
    );
    if (picked == null || !mounted) return;
    setState(() => _photo = picked);
  }

  Future<void> _save() async {
    final t = AppLocalizations.of(context);
    final amountText = _amount.text.trim().replaceAll(',', '.');
    final amount = double.tryParse(amountText);
    if (amount == null || amount <= 0) {
      setState(() => _error =
          t.isRussian ? 'Укажите сумму больше 0.' : 'Indica un importe mayor que 0.');
      return;
    }
    if (_description.text.trim().isEmpty) {
      setState(() => _error = t.isRussian
          ? 'Укажите, на что потрачено.'
          : 'Indica en que se ha gastado.');
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.api.createCashExpense(
        amount: amountText,
        description: _description.text.trim(),
        category: _category,
        date: _expenseDate,
        employeeId: widget.canChooseEmployee ? _employeeId : null,
        receiptPath: _photo?.path,
      );
      if (mounted) Navigator.pop(context, true);
    } on AnnaApiException catch (error) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _error = formatApiError(error);
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _error = error.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final locale = t.locale.languageCode;
    final bottom = MediaQuery.viewInsetsOf(context).bottom;
    final date = _expenseDate;
    return Padding(
      padding: EdgeInsets.fromLTRB(18, 16, 18, bottom + 22),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    t.isRussian ? 'Расход из кассы' : 'Gasto de caja',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                IconButton(
                  onPressed: _saving ? null : () => Navigator.pop(context),
                  icon: Icon(Icons.close),
                ),
              ],
            ),
            if (date != null)
              Text(
                DateFormat('d MMMM yyyy', locale).format(date),
                style: TextStyle(color: AnnaColors.muted, fontSize: 14),
              ),
            const SizedBox(height: 14),
            TextField(
              controller: _amount,
              autofocus: true,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: t.isRussian ? 'Сумма' : 'Importe',
                suffixText: 'EUR',
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _description,
              maxLength: 200,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: t.isRussian ? 'На что' : '¿En qué?',
                hintText:
                    t.isRussian ? 'Хлеб в Eroski' : 'Pan en Eroski',
              ),
            ),
            const SizedBox(height: 4),
            Text(
              t.isRussian ? 'Категория (необязательно)' : 'Categoría (opcional)',
              style: TextStyle(color: AnnaColors.muted, fontSize: 13),
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final item in _categories)
                  ChoiceChip(
                    label: Text(_categoryLabel(t, item)),
                    selected: _category == item['value'],
                    onSelected: (selected) => setState(() =>
                        _category = selected ? item['value'].toString() : ''),
                  ),
              ],
            ),
            if (widget.canChooseEmployee) ...[
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _employeeId,
                decoration: InputDecoration(
                  labelText: t.isRussian ? 'Кто взял' : '¿Quién lo cogió?',
                ),
                items: [
                  DropdownMenuItem(
                    value: '',
                    child: Text(t.isRussian ? 'Я' : 'Yo'),
                  ),
                  for (final employee in _employees)
                    DropdownMenuItem(
                      value: employee.valueAsText('id') ?? '',
                      child: Text(employee.valueAsText('full_name') ?? '-'),
                    ),
                ],
                onChanged: (value) => setState(() => _employeeId = value ?? ''),
              ),
            ],
            const SizedBox(height: 12),
            if (_photo == null)
              OutlinedButton.icon(
                onPressed: _saving ? null : _pickPhoto,
                icon: Icon(Icons.photo_camera_outlined),
                label: Text(t.isRussian
                    ? 'Фото чека (необязательно)'
                    : 'Foto del ticket (opcional)'),
              )
            else
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.file(
                      File(_photo!.path),
                      width: 72,
                      height: 72,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 12),
                  TextButton.icon(
                    onPressed: _saving ? null : _pickPhoto,
                    icon: Icon(Icons.refresh),
                    label: Text(t.isRussian ? 'Другое фото' : 'Cambiar'),
                  ),
                  IconButton(
                    onPressed:
                        _saving ? null : () => setState(() => _photo = null),
                    icon: Icon(Icons.delete_outline),
                  ),
                ],
              ),
            if (_error != null) ...[
              const SizedBox(height: 10),
              Text(_error!, style: TextStyle(color: AnnaColors.danger)),
            ],
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _saving ? null : _save,
                icon: _saving
                    ? const SizedBox.square(
                        dimension: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Icon(Icons.remove_circle_outline),
                label: Text(
                    t.isRussian ? 'Сохранить расход' : 'Guardar gasto'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
