import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';

import 'package:movies_app/main.dart';

// Fake server answer, so the tests do not need the internet.
const moviesJson = '''
{
  "movies": [
    {"id": 1, "title": "Inception", "year": "2010", "genres": ["Action", "Sci-Fi"], "posterUrl": ""}
  ]
}
''';

void main() {
  testWidgets('shows the spinner, then the list', (tester) async {
    final client = MockClient((request) async {
      await Future.delayed(const Duration(seconds: 1));
      return http.Response(moviesJson, 200);
    });

    await http.runWithClient(() async {
      await tester.pumpWidget(const MyApp());
      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      await tester.pumpAndSettle(const Duration(seconds: 1));
      expect(find.text('Inception'), findsOneWidget);
      expect(find.text('Action, Sci-Fi - 2010'), findsOneWidget);
      expect(find.byIcon(Icons.movie), findsOneWidget);
    }, () => client);
  });

  testWidgets('shows the error, then Retry loads the list', (tester) async {
    int calls = 0;
    final client = MockClient((request) async {
      calls++;
      // The first request fails, the second one works.
      return calls == 1
          ? http.Response('Not found', 404)
          : http.Response(moviesJson, 200);
    });

    await http.runWithClient(() async {
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();
      expect(find.textContaining('Error'), findsOneWidget);

      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();
      expect(find.text('Inception'), findsOneWidget);
      expect(calls, 2);
    }, () => client);
  });
}
