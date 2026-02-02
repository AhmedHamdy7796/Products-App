import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:products/features/home/data/data_source/home_remote_data_source.dart';
import 'package:products/features/home/presentation/cubits/categories_cubit/categories_state.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  late final HomeRemoteDataSource homeRemoteDataSource;

  CategoriesCubit(this.homeRemoteDataSource)
    : super(CategoriesInitial());

  Future<void> getCategories() async {
    emit(CategoriesLoading());
    try {
      final categories = await homeRemoteDataSource
          .getCategories();
      emit(CategoriesSuccess(categories));
    } catch (e) {
      emit(CategoriesError(e.toString()));
    }
  }
}
