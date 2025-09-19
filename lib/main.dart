import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_and_database/features/data/datasources/firebase_auth_datasource.dart';
import 'package:provider_and_database/features/data/repositories/auth_repository_impl.dart';
import 'package:provider_and_database/features/domain/repositories/auth_repository.dart';
import 'package:provider_and_database/features/presentation/pages/login_screen.dart';
import 'package:provider_and_database/features/presentation/providers/auth_provider.dart';
import 'package:provider_and_database/features/presentation/providers/theme_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  final FirebaseAuthDataSource dataSource = FirebaseAuthDataSource();
  final AuthRepository authRepository = AuthRepositoryImpl(dataSource);
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(
          create: (_) => AuthenticationProvider(authRepository),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: LoginScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
