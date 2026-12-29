import 'package:anna_salon_mobile/api/anna_api.dart';
import 'package:anna_salon_mobile/l10n/app_localizations.dart';
import 'package:anna_salon_mobile/models/api_record.dart';
import 'package:anna_salon_mobile/screens/calendar_screen.dart';
import 'package:anna_salon_mobile/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

String _day(DateTime value) => DateFormat('yyyy-MM-dd').format(value);

class VacationApi extends AnnaApi {
  VacationApi({this.onVacation = false});

  bool onVacation;
  bool conflict = false;
  final calls = <Map<String, Object?>>[];

  @override
  Future<ApiCollection> employees() async => ApiCollection.fromJson({
        'results': [
          {
            'id': 1,
            'full_name': 'Anna',
            'vacation_remaining_by_year': {
              for (var y = 2020; y < 2100; y++) '$y': 10,
            },
          }
        ]
      });

  @override
  Future<ApiDocument> setEmployeeVacationDay(
    Object employeeId, {
    required DateTime date,
    DateTime? dateTo,
    String action = 'set',
    bool confirm = false,
  }) async {
    calls.add({
      'employee': '$employeeId',
      'days': dateTo!.difference(date).inHours ~/ 23 + 1,
      'action': action,
      'confirm': confirm,
    });
    if (conflict && !confirm) {
      throw AnnaApiException(
        'conflict',
        statusCode: 409,
        body: '{"code":"vacation_has_bookings","conflicts":'
            '[{"id":5,"client_name":"Marta","start_at":"2027-03-08T10:30"}]}',
      );
    }
    onVacation = action == 'set';
    return ApiDocument.fromJson({'employee': 1});
  }

  @override
  Future<ApiCollection> calendarDay(DateTime date, {String? cancelled}) async =>
      ApiCollection.fromJson({
        'date': _day(date),
        'cancellation_dates': [],
        'bookings': [],
        'employees': [
          {
            'employee': {'id': 1, 'full_name': 'Anna', 'first_name': 'Anna'},
            'schedule': null,
            'vacation': onVacation
                ? {
                    'date_from': _day(date),
                    'date_to': _day(date.add(const Duration(days: 6))),
                  }
                : null,
            'time_blocks': [],
          }
        ],
      });
}

Future<void> _pump(WidgetTester tester, VacationApi api) async {
  await tester.binding.setSurfaceSize(const Size(390, 1000));
  addTearDown(() => tester.binding.setSurfaceSize(null));
  await tester.pumpWidget(MaterialApp(
    theme: buildAnnaTheme(),
    locale: const Locale('ru'),
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    home: Scaffold(body: CalendarScreen(api: api, canManageStaff: true)),
  ));
  await tester.pumpAndSettle();
}

Future<void> _openVacationForm(WidgetTester tester) async {
  await tester.tapAt(const Offset(150, 700));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Новая пауза / блок'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Встреча'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Отпуск').last);
  await tester.pumpAndSettle();
}

void main() {
  setUp(() async {
    FlutterSecureStorage.setMockInitialValues({});
    await initializeDateFormatting('ru');
  });

  testWidgets('A week of vacation is sent as one period', (tester) async {
    final api = VacationApi();
    await _pump(tester, api);
    await _openVacationForm(tester);
    expect(find.text('Начало'), findsNothing);
    await tester.tap(find.text('Неделя').last);
    await tester.pumpAndSettle();
    expect(find.textContaining('Выбрано дней: 7'), findsOneWidget);
    await tester.tap(find.text('Отметить отпуск'));
    await tester.pumpAndSettle();
    expect(api.calls, [
      {'employee': '1', 'days': 7, 'action': 'set', 'confirm': false}
    ]);
    expect(find.text('Отметить отпуск'), findsNothing);
  });

  testWidgets('Bookings on those days need a confirmation', (tester) async {
    final api = VacationApi()..conflict = true;
    await _pump(tester, api);
    await _openVacationForm(tester);
    await tester.tap(find.text('Отметить отпуск'));
    // Not pumpAndSettle: the button spinner keeps turning behind the dialog.
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.textContaining('08.03 10:30 · Marta'), findsOneWidget);
    await tester.tap(find.text('Отмена').last);
    await tester.pumpAndSettle();
    expect(api.calls.length, 1);
    await tester.tap(find.text('Отметить отпуск'));
    // Not pumpAndSettle: the button spinner keeps turning behind the dialog.
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text('Всё равно отметить'));
    await tester.pumpAndSettle();
    expect(api.calls.last['confirm'], true);
  });

  testWidgets('The whole period can be removed from the calendar',
      (tester) async {
    final api = VacationApi(onVacation: true);
    await _pump(tester, api);
    expect(find.text('Отпуск'), findsWidgets);
    await tester.tapAt(const Offset(150, 700));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Убрать весь период'));
    await tester.pumpAndSettle();
    expect(api.calls.single['action'], 'clear');
    expect(api.calls.single['days'], 7);
    expect(find.textContaining('Отпуск'), findsNothing);
  });
}
