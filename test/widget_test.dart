import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tpc3/data/repositories/mock_auth_repository.dart';
import 'package:tpc3/main.dart';

void main() {
  testWidgets('Login Screen should be the first page',
      (WidgetTester tester) async {
    // Build our app and trigger a frame.
    final mockRepo = MockAuthRepository();
    await tester.pumpWidget(MyApp(authRepository: mockRepo));

    // Verify if Login Screen components are found
    expect(find.byKey(const Key('emailField')), findsOneWidget);
    expect(find.byKey(const Key('passwordField')), findsOneWidget);
    expect(find.byKey(const Key('loginButton')), findsOneWidget);
  });
}
