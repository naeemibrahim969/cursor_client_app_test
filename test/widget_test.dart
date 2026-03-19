// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;

import 'package:cursor_project/main.dart';
import 'package:cursor_project/features/auth/login/data/datasources/login_remote_data_source.dart';
import 'package:cursor_project/features/auth/login/data/repositories/login_repository_impl.dart';
import 'package:cursor_project/features/auth/login/domain/usecases/login_use_case.dart';

void main() {
  testWidgets('Login screen renders smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    final client = http.Client();
    const baseUrl = 'https://example.com/api';

    final remoteDataSource = LoginRemoteDataSourceImpl(client: client, baseUrl: baseUrl);
    final repository = LoginRepositoryImpl(remoteDataSource: remoteDataSource);
    final loginUseCase = LoginUseCase(repository: repository);

    await tester.pumpWidget(MyApp(loginUseCase: loginUseCase));

    expect(find.text('Login'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(2));
  });
}
