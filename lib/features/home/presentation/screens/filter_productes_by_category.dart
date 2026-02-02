import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

import 'package:products/features/home/presentation/widgets/products_grid.dart';

class FilterProductesByCategory extends StatefulWidget {
  final String categoryName;
  const FilterProductesByCategory({super.key, required this.categoryName});

  @override
  State<FilterProductesByCategory> createState() =>
      _FilterProductesByCategoryState();
}

class _FilterProductesByCategoryState extends State<FilterProductesByCategory> {
  final dio = Dio();
  bool isLoading = true;
  List<dynamic> products = [];

  @override
  void initState() {
    super.initState();
    filterProductsByCategory();
  }

  Future<void> filterProductsByCategory() async {
    try {
      var response = await dio.get(
        'https://dummyjson.com/products/category/${widget.categoryName}',
      );

      setState(() {
        products = response.data['products'];
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(widget.categoryName),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios),
        ),
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : ProductsGrid(products: products),
    );
  }
}
