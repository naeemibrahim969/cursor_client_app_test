import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

import 'features/auth/login/data/datasources/login_remote_data_source.dart';
import 'features/auth/login/data/repositories/login_repository_impl.dart';
import 'features/auth/login/domain/usecases/login_use_case.dart';
import 'features/auth/login/presentation/bloc/login_bloc.dart';
import 'features/auth/login/presentation/pages/login_screen.dart';

void main() {
  final client = http.Client();
  const baseUrl = 'https://example.com/api';

  final remoteDataSource = LoginRemoteDataSourceImpl(client: client, baseUrl: baseUrl);
  final repository = LoginRepositoryImpl(remoteDataSource: remoteDataSource);
  final loginUseCase = LoginUseCase(repository: repository);

  runApp(MyApp(loginUseCase: loginUseCase));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.loginUseCase});

  final LoginUseCase loginUseCase;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LoginBloc(loginUseCase: loginUseCase),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const LoginScreen(),
      ),
    );
  }
}
