import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:products/features/home/data/data_source/home_remote_data_source.dart';
import 'package:products/features/home/presentation/cubits/products_cubit/products_state.dart';

class ProductCubit extends Cubit<ProductState> {
  final HomeRemoteDataSource homeRemoteDataSource;

  ProductCubit({required this.homeRemoteDataSource}) : super(ProductInitial());

  Future<void> getProducts() async {
    emit(ProductLoading());
    try {
      final productList = await homeRemoteDataSource.fetchProducts();
      final categoryList = await homeRemoteDataSource.getCategories();

      emit(ProductSuccess(products: productList, categories: categoryList));
    } catch (e) {
      emit(ProductError('Failed to load data: ${e.toString()}'));
    }
  }
}
