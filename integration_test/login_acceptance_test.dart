import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patrol/patrol.dart';
import 'package:mocktail/mocktail.dart';

import 'package:tpc3/main.dart';
import 'package:tpc3/domain/repositories/auth_repository.dart';

// Create the Mock
class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late MockAuthRepository mockAuthRepository;

  setUp(() {
    mockAuthRepository = MockAuthRepository();
  });

  patrolTest(
    'Successful Login',
    ($) async {
      // GIVEN: The AuthRepository is mocked using mocktail.
      // Configure it to return true (success) immediately when signIn is called with valid credentials.
      when(() => mockAuthRepository.signIn('test@example.com', 'password123'))
          .thenAnswer((_) async => true);

      // AND: The app is initialized, injecting this Mock repository instead of the real one.
      await $.pumpWidgetAndSettle(MyApp(authRepository: mockAuthRepository));

      // WHEN: We use Patrol’s $ selector syntax to find the fields by Key.
      // Enter 'test@example.com' into the email field.
      await $(const Key('emailField')).enterText('test@example.com');
      
      // AND: Enter 'password123' into the password field.
      await $(const Key('passwordField')).enterText('password123');

      // AND: Tap the login button.
      await $(const Key('loginButton')).tap();

      // THEN: Verify that the app navigates or shows a 'Welcome' message.
      expect($('Welcome!'), findsOneWidget);

      // AND: Ensure the mock repository was called exactly once with the expected credentials.
      verify(() => mockAuthRepository.signIn('test@example.com', 'password123')).called(1);
    },
  );
}
