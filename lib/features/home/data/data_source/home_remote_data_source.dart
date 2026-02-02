import 'package:dio/dio.dart';

class HomeRemoteDataSource {
  final Dio dio;

  HomeRemoteDataSource(this.dio);

  Future<List<dynamic>> getCategories() async {
    try {
      final response = await dio.get(
        'https://dummyjson.com/products/categories',
      );

      return response.data;
    } catch (e) {
      throw Exception('Failed to load categories: $e');
    }
  }

  Future<List<dynamic>> fetchProducts() async {
    try {
      final response = await dio.get(
        'https://dummyjson.com/products',
      );

      return response.data['products'];
    } catch (e) {
      throw Exception('Failed to load products: $e');
    }
  }
}
