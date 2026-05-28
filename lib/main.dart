import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/auth/auth_bloc.dart';
import 'bloc/finance/finance_bloc.dart';

import 'repositories/auth_repository.dart';
import 'repositories/finance_repository.dart';

import 'pages/login_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(
          create: (_) =>AuthBloc(AuthRepository(),),
        ),
        BlocProvider<FinanceBloc>(
          create: (_) =>FinanceBloc(FinanceRepository(),),
        ),
      ],
      child: const MyApp(),
    ),
  );
}
class MyApp extends StatelessWidget {
  const MyApp({
    super.key
  });
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner:false,
      title:'FinanceKu',
      theme:ThemeData(
        useMaterial3:true,
        primarySwatch:Colors.blue,
      ),
      home:LoginPage(),
    );

  }

}