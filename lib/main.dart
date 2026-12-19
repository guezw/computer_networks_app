import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'pages/detail_page.dart';
import 'pages/home/bloc/home_bloc.dart';
import 'pages/home/home_page.dart';
import 'pages/login_page.dart';
import 'pages/profile_page.dart';
import 'pages/register_page.dart';
import 'routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: Routes.home,
      routes: {
        // Для HomePage создаётся BlocProvider: при переходе на маршрут
        // создаётся новый экземпляр HomeBloc и автоматически закрывается,
        // когда маршрут удаляется из дерева.
        Routes.home: (context) => BlocProvider(
              create: (_) => HomeBloc(),
              child: const HomePage(),
            ),
        Routes.detail: (context) => const DetailPage(),
        Routes.login: (context) => const LoginPage(),
        Routes.register: (context) => const RegisterPage(),
        Routes.profile: (context) => const ProfilePage(),
      },
    );
  }
}
