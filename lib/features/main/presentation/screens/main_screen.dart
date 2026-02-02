import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:products/features/home/presentation/cubits/products_cubit/products_cubit.dart';
import 'package:products/features/home/presentation/screens/products_screen.dart';
import 'package:products/features/home/presentation/screens/add_product_screen.dart';
import 'package:products/features/profile/presentation/screens/profile_screen.dart';
import 'package:products/features/home/data/data_source/home_remote_data_source.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  // List of pages to navigate between
  final List<Widget> _pages = [
    BlocProvider(
      create: (context) => ProductCubit(
        homeRemoteDataSource: HomeRemoteDataSource(Dio()),
      )..getProducts(),
      child: const ProductsScreen(),
    ),
    const AddProductScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        selectedItemColor: const Color(0xFF5A009D),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add),
            label: 'Add',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}


// 1- State management in Flutter separates the UI from the business logic.
// 2- It organizes app state and keeps the UI consistent with changesز






