import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../api/anna_api.dart';
import '../l10n/app_localizations.dart';
import '../theme/app_theme.dart';

/// "Modificadas": bookings whose date/time, employee, service or duration
/// changed — before → after, who and when. Data: GET /api/v1/booking-changes/.
class BookingChangesSheet extends StatefulWidget {
  const BookingChangesSheet({
    super.key,
    required this.api,
    this.bookingId,
    this.clientId,
    this.dateFrom,
    this.dateTo,
    this.onOpenBooking,
  });

  final AnnaApi api;
  final Object? bookingId;
  final Object? clientId;
  final DateTime? dateFrom;
  final DateTime? dateTo;

  /// Called with (bookingId, new start) when an entry is tapped.
  final void Function(String bookingId, DateTime? startAt)? onOpenBooking;

  static Future<void> show(
    BuildContext context, {
    required AnnaApi api,
    Object? bookingId,
    Object? clientId,
    DateTime? dateFrom,
    DateTime? dateTo,
    void Function(String bookingId, DateTime? startAt)? onOpenBooking,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => BookingChangesSheet(
        api: api,
        bookingId: bookingId,
        clientId: clientId,
        dateFrom: dateFrom,
        dateTo: dateTo,
        onOpenBooking: onOpenBooking,
      ),
    );
  }

  @override
  State<BookingChangesSheet> createState() => _BookingChangesSheetState();
}

class _BookingChangesSheetState extends State<BookingChangesSheet> {
  final List<Map<String, dynamic>> _items = [];
  int _page = 0;
  bool _hasMore = true;
  bool _loading = false;
  Object? _error;
  late bool _onlyDates = widget.dateFrom != null || widget.dateTo != null;

  @override
  void initState() {
    super.initState();
    _loadMore();
  }

  Future<void> _reload() async {
    setState(() {
      _items.clear();
      _page = 0;
      _hasMore = true;
      _error = null;
    });
    await _loadMore();
  }

  Future<void> _loadMore() async {
    if (_loading || !_hasMore) return;
    setState(() => _loading = true);
    try {
      final data = await widget.api.bookingChanges(
        page: _page + 1,
        bookingId: widget.bookingId,
        clientId: widget.clientId,
        dateFrom: _onlyDates ? widget.dateFrom : null,
        dateTo: _onlyDates ? widget.dateTo : null,
      );
      final results = (data['results'] as List? ?? const [])
          .whereType<Map>()
          .map((item) => Map<String, dynamic>.from(item))
          .toList();
      if (!mounted) return;
      setState(() {
        _items.addAll(results);
        _page += 1;
        _hasMore = data['next'] != null;
      });
    } catch (error) {
      if (mounted) setState(() => _error = error);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final ru = AppLocalizations.of(context).isRussian;
    final hasDates = widget.dateFrom != null || widget.dateTo != null;
    final dayFormat = DateFormat('dd.MM');
    String range() {
      final from = widget.dateFrom;
      final to = widget.dateTo;
      if (from != null && to != null && from != to) {
        return '${dayFormat.format(from)} – ${dayFormat.format(to)}';
      }
      return dayFormat.format((from ?? to)!);
    }

    return SizedBox(
      height: MediaQuery.sizeOf(context).height * .8,
      child: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 8, 0),
          child: Row(children: [
            const Icon(Icons.edit_calendar, color: AnnaColors.warning),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                ru ? 'Изменённые записи' : 'Reservas modificadas',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            IconButton(
              tooltip: ru ? 'Закрыть' : 'Cerrar',
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.close),
            ),
          ]),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            ru
                ? 'Перенос даты/времени, смена мастера, услуги или длительности: было → стало, кто и когда.'
                : 'Cambios de fecha/hora, especialista, servicio o duración: antes → ahora, quién y cuándo.',
            style: TextStyle(fontSize: 12, color: AnnaColors.muted),
          ),
        ),
        if (hasDates)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Wrap(spacing: 8, children: [
              ChoiceChip(
                label: Text(ru ? 'Дни: ${range()}' : 'Días: ${range()}'),
                selected: _onlyDates,
                onSelected: (_) {
                  if (_onlyDates) return;
                  _onlyDates = true;
                  _reload();
                },
              ),
              ChoiceChip(
                label: Text(ru ? 'Все' : 'Todas'),
                selected: !_onlyDates,
                onSelected: (_) {
                  if (!_onlyDates) return;
                  _onlyDates = false;
                  _reload();
                },
              ),
            ]),
          ),
        const SizedBox(height: 8),
        Expanded(child: _buildList(ru)),
      ]),
    );
  }

  Widget _buildList(bool ru) {
    if (_items.isEmpty && _loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_items.isEmpty && _error != null) {
      return Center(
        child: TextButton.icon(
          icon: const Icon(Icons.refresh),
          label: Text(ru ? 'Ошибка загрузки. Повторить' : 'Error al cargar. Reintentar'),
          onPressed: _reload,
        ),
      );
    }
    if (_items.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            ru ? 'Изменённых записей нет' : 'No hay reservas modificadas',
            textAlign: TextAlign.center,
          ),
        ),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      itemCount: _items.length + (_hasMore ? 1 : 0),
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (_, index) {
        if (index >= _items.length) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Center(
              child: _loading
                  ? const CircularProgressIndicator()
                  : TextButton(
                      onPressed: _loadMore,
                      child: Text(ru ? 'Показать ещё' : 'Cargar más'),
                    ),
            ),
          );
        }
        return BookingChangeTile(
          change: _items[index],
          showClient: widget.clientId == null && widget.bookingId == null,
          onTap: widget.onOpenBooking == null
              ? null
              : () {
                  final change = _items[index];
                  final start = DateTime.tryParse(
                      (change['new'] as Map?)?['start_at']?.toString() ?? '');
                  Navigator.pop(context);
                  widget.onOpenBooking!(
                      change['booking_id'].toString(), start);
                },
        );
      },
    );
  }
}

class BookingChangeTile extends StatelessWidget {
  const BookingChangeTile({
    super.key,
    required this.change,
    this.showClient = true,
    this.onTap,
  });

  final Map<String, dynamic> change;
  final bool showClient;
  final VoidCallback? onTap;

  static String _date(Object? value) {
    final parsed = DateTime.tryParse(value?.toString() ?? '');
    if (parsed == null) return '';
    return DateFormat('dd.MM.yy HH:mm').format(parsed);
  }

  String _side(Map side, Set<String> fields, bool ru) {
    final parts = <String>[];
    final start = _date(side['start_at']);
    parts.add(start.isEmpty ? (ru ? 'неизвестно' : 'desconocido') : start);
    final minutes = side['duration_minutes'];
    if (minutes != null) parts.add('$minutes min');
    final employee = side['employee_name']?.toString() ?? '';
    if (employee.isNotEmpty) parts.add(employee);
    final service = side['service_name']?.toString() ?? '';
    if (service.isNotEmpty && fields.contains('service')) parts.add(service);
    return parts.join(' · ');
  }

  String _actor(bool ru) {
    final kind = change['actor_kind']?.toString() ?? '';
    final label = change['actor_label']?.toString() ?? '';
    final kindText = switch (kind) {
      'staff' => ru ? 'Сотрудник' : 'Personal',
      'client' => ru ? 'Клиент' : 'Cliente',
      'treatwell' => 'Treatwell',
      'website' => ru ? 'Сайт' : 'Web',
      'system' => ru ? 'Система' : 'Sistema',
      _ => ru ? 'Неизвестно' : 'Desconocido',
    };
    if (label.isEmpty || label == kindText) return kindText;
    return '$kindText: $label';
  }

  @override
  Widget build(BuildContext context) {
    final ru = AppLocalizations.of(context).isRussian;
    final fields =
        (change['changed_fields'] as List? ?? const []).map((e) => '$e').toSet();
    final fieldNames = <String>[
      if (fields.contains('time')) ru ? 'время' : 'hora',
      if (fields.contains('employee')) ru ? 'мастер' : 'especialista',
      if (fields.contains('service')) ru ? 'услуга' : 'servicio',
      if (fields.contains('duration')) ru ? 'длительность' : 'duración',
    ];
    final previous = Map<String, dynamic>.from(change['previous'] as Map? ?? {});
    final current = Map<String, dynamic>.from(change['new'] as Map? ?? {});
    final cancelledNow = change['booking_status'] == 'cancelled';
    final reconstructed = change['reconstructed'] == true;
    final muted = TextStyle(fontSize: 12, color: AnnaColors.muted);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(
              child: Text(
                showClient
                    ? (change['client_name']?.toString() ?? '')
                    : (ru ? 'Изменено: ' : 'Cambio: ') + fieldNames.join(', '),
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
            if (cancelledNow)
              Text(ru ? 'сейчас отменена' : 'ahora cancelada',
                  style: const TextStyle(
                      fontSize: 12, color: AnnaColors.danger)),
          ]),
          if (showClient && fieldNames.isNotEmpty)
            Text((ru ? 'Изменено: ' : 'Cambio: ') + fieldNames.join(', '),
                style: muted),
          const SizedBox(height: 4),
          Text('${ru ? 'Было' : 'Antes'}: ${_side(previous, fields, ru)}',
              style: TextStyle(
                  color: AnnaColors.muted,
                  decoration: TextDecoration.lineThrough,
                  decorationColor: AnnaColors.muted)),
          Text('${ru ? 'Стало' : 'Ahora'}: ${_side(current, fields, ru)}',
              style: const TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text(
            '${_actor(ru)} · ${_date(change['changed_at'])}'
            '${reconstructed ? (ru ? ' · восстановлено из старого журнала' : ' · recuperado del registro antiguo') : ''}',
            style: muted,
          ),
        ]),
      ),
    );
  }
}
