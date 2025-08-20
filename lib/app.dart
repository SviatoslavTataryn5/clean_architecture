import 'package:clean_architetion/router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/configs/theme/app_theme.dart';
import 'core/constants/constants.dart';
import 'features/user/presentation/bloc/user_bloc.dart';
import 'injection.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final router = getIt<AppRouter>();
    return BlocProvider(
      create: (context) => getIt<UserBloc>()..add(GetUsers()),
      child: MaterialApp.router(
        routerConfig: router.route,
        title: appName,
        theme: AppTheme.lightTheme,
      ),
    );
  }
}
