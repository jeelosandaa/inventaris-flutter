import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/auth/auth_bloc.dart';
import 'bloc/category/category_bloc.dart';
import 'bloc/product/product_bloc.dart';
import 'repositories/auth_repository.dart';
import 'repositories/category_repository.dart';
import 'repositories/product_repository.dart';
import 'screens/auth/login_screen.dart';
import 'screens/dashboard/dashboard_screen.dart';

void main() {
  runApp(const InventarisApp());
}

class InventarisApp extends StatelessWidget {
  const InventarisApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (_) => AuthRepository()),
        RepositoryProvider(create: (_) => CategoryRepository()),
        RepositoryProvider(create: (_) => ProductRepository()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (ctx) => AuthBloc(ctx.read<AuthRepository>())
              ..add(AuthCheckStatus()),
          ),
          BlocProvider(
            create: (ctx) => CategoryBloc(ctx.read<CategoryRepository>()),
          ),
          BlocProvider(
            create: (ctx) => ProductBloc(ctx.read<ProductRepository>()),
          ),
        ],
        child: MaterialApp(
          title: 'Inventaris App',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF1565C0),
              primary: const Color(0xFF1565C0),
            ),
            useMaterial3: true,
            fontFamily: 'Roboto',
          ),
          // Router: redirect berdasarkan auth state
          home: BlocBuilder<AuthBloc, AuthState>(
            builder: (context, state) {
              if (state is AuthLoading || state is AuthInitial) {
                return const Scaffold(
                  body: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.inventory_2_outlined,
                            size: 64, color: Color(0xFF1565C0)),
                        SizedBox(height: 16),
                        CircularProgressIndicator(),
                      ],
                    ),
                  ),
                );
              }

              if (state is AuthAuthenticated) {
                return const DashboardScreen();
              }

              // AuthUnauthenticated atau AuthError
              return const LoginScreen();
            },
          ),
        ),
      ),
    );
  }
}
