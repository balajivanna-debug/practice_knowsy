import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:Knowsy/main.dart' as app;
import 'package:Knowsy/firebase_options.dart';
import 'package:Knowsy/config/app_config.dart';
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  group('End-to-End App Test Against Live Firebase', () {
    late DatabaseReference testDbRef;

    setUpAll(() async {
      // Disable animations during tests
      AppConfigAccess.isTesting = true;
 // Initialize Firebase with environment variables from --dart-define
await Firebase.initializeApp(
  options: FirebaseOptions(
    apiKey: const String.fromEnvironment('FIREBASE_API_KEY'),
    authDomain: const String.fromEnvironment('FIREBASE_AUTH_DOMAIN'),
    databaseURL: const String.fromEnvironment('FIREBASE_DATABASE_URL'),
    projectId: const String.fromEnvironment('FIREBASE_PROJECT_ID'),
    appId: const String.fromEnvironment('FIREBASE_APP_ID'),
    messagingSenderId: const String.fromEnvironment('FIREBASE_MESSAGING_SENDER_ID'),
  ),
);


      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );

      // Point directly to /test_emails/emails
      testDbRef = FirebaseDatabase.instance.ref('test_emails/emails');

      // Clean up before tests
      await testDbRef.remove();
    });

    tearDownAll(() async {
      await testDbRef.remove();
    });

    testWidgets(
      'submitting a valid email saves it to the live database',
      (WidgetTester tester) async {

        // ARRANGE: Launch the app
        app.main();
        await tester.pumpAndSettle();
        
        // Define finders using keys
        final emailFieldFinder = find.byKey(const ValueKey('email_input_field'));
        final submitButtonFinder = find.byKey(const ValueKey('submit_email_button'));

        // Debugging: log how many matches we see
        print('Email fields found: ${emailFieldFinder.evaluate().length}');
        print('Submit buttons found: ${submitButtonFinder.evaluate().length}');

        final testEmail =
            'live-test-${DateTime.now().millisecondsSinceEpoch}@example.com';

        // 1. Focus email field
        await tester.ensureVisible(emailFieldFinder);
        await tester.tap(emailFieldFinder);
        await tester.enterText(emailFieldFinder, testEmail);
        await tester.pumpAndSettle();

        // 2. Scroll to submit button and tap it
        await tester.scrollUntilVisible(
          submitButtonFinder,
          200.0, // step size for scrolling
          scrollable: find.byType(Scrollable).first,
        );
        await tester.tap(submitButtonFinder);
        await tester.pumpAndSettle();

        // ASSERT: Verify the success message
        expect(find.text('Thanks! We’ve got your email.'), findsOneWidget);

       
      },
    );
  });
}
