import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/cart/cart_bloc.dart';
import 'bloc/auth/auth_bloc.dart';
import 'repositories/product_repository.dart';
import 'repositories/auth_repository.dart';
import 'screens/login_screen.dart';
import 'screens/product_list_screen.dart';
import 'screens/cart_screen.dart';

void main() {
  runApp(const EcommerceApp());
}

class EcommerceApp extends StatelessWidget {
  const EcommerceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (_) => ProductRepository()),
        RepositoryProvider(create: (_) => AuthRepository()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => CartBloc()),
          BlocProvider(create: (ctx) => AuthBloc(ctx.read<AuthRepository>())..add(AppStarted())),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'E-Commerce UI',
          theme: ThemeData(
            useMaterial3: true,
            colorSchemeSeed: Colors.blue,
            scaffoldBackgroundColor: const Color(0xFFF7F9FC),
            inputDecorationTheme: const InputDecorationTheme(
              border: OutlineInputBorder(),
            ),
          ),
          home: BlocBuilder<AuthBloc, AuthState>(
            builder: (context, state) {
              if (state is AuthLoading) {
                return const Scaffold(body: Center(child: CircularProgressIndicator()));
              } else if (state is AuthAuthenticated) {
                return const ProductListScreen();
              } else {
                return const LoginScreen();
              }
            },
          ),
          routes: {
            '/products': (_) => const ProductListScreen(),
            '/cart': (_) => const CartScreen(),
          },
        ),
      ),
    );
  }
}
