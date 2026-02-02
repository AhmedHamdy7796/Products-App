import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:products/features/auth/presentation/screens/login_screen.dart';
import 'package:products/features/home/presentation/cubits/themes_cubit/app_theme_cubit.dart';
import 'package:provider/provider.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:products/features/home/presentation/cubits/products_cubit/products_cubit.dart';
import 'package:products/features/home/data/data_source/home_remote_data_source.dart';

void main() {
  runZonedGuarded(
    () {
      runApp(
        MultiProvider(
          providers: [
            BlocProvider(
              create: (_) => ProductCubit(
                homeRemoteDataSource: HomeRemoteDataSource(
                  Dio(),
                ),
              )..getProducts(),
            ),
            BlocProvider(create: (_) => ThemeCubit()),
          ],

          child: ProductsApp(),
        ),
      );
    },
    (error, stack) {
      debugPrint('Global Error Caught: $error');
      debugPrint(stack.toString());
    },
  );
}

class ProductsApp extends StatelessWidget {
  const ProductsApp({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, themeMode) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData.light(),
          darkTheme: ThemeData.dark(),
          themeMode: themeMode, // <-- هنا ThemeMode يتحكم في Light/Dark
          home: const LoginScreen(),
        );
      },
    );
  }
}

