import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:anna_salon_mobile/api/anna_api.dart';
import 'package:anna_salon_mobile/l10n/app_localizations.dart';
import 'package:anna_salon_mobile/models/api_record.dart';
import 'package:anna_salon_mobile/screens/clients_screen.dart';
import 'package:anna_salon_mobile/theme/app_theme.dart';

class SearchApi extends AnnaApi {
  final searches = <String>[];
  final pending = <Completer<ApiCollection>>[];

  @override
  Future<ApiCollection> clients({
    int? page,
    String search = '',
    String filter = '',
    String ordering = 'name',
  }) {
    searches.add(search);
    pending.add(Completer<ApiCollection>());
    return pending.last.future;
  }
}

ApiCollection _result(String name) => ApiCollection.fromJson({
      'count': 1,
      'results': [
        {'id': 1, 'full_name': name}
      ],
    });

void main() {
  testWidgets('Search field keeps focus and list while results load',
      (tester) async {
    final api = SearchApi();
    await tester.pumpWidget(MaterialApp(
      theme: buildAnnaTheme(),
      locale: const Locale('es'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: Scaffold(body: ClientsScreen(api: api, canManagePhotos: false)),
    ));
    await tester.pump();
    api.pending.last.complete(_result('Marta Uno'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Marta Uno'), findsWidgets);

    await tester.enterText(find.byType(TextField), 'tor');
    await tester.pump(const Duration(milliseconds: 400));
    expect(api.searches.last, 'tor');

    // Request in flight: field, focus and previous list are still there.
    expect(find.byType(TextField), findsOneWidget);
    expect(tester.state<EditableTextState>(find.byType(EditableText))
        .widget.focusNode.hasFocus, isTrue);
    expect(find.textContaining('Marta Uno'), findsWidgets);

    api.pending.last.complete(_result('Torres Dos'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Torres Dos'), findsWidgets);
    expect(find.textContaining('Marta Uno'), findsNothing);
    expect(tester.state<EditableTextState>(find.byType(EditableText))
        .widget.focusNode.hasFocus, isTrue);
  });
}
