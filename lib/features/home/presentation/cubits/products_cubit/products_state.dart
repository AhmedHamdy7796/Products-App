abstract class ProductState {}

class ProductInitial extends ProductState {}

class ProductLoading extends ProductState {}

class ProductSuccess extends ProductState {
  final List<dynamic> products;
  final List<dynamic> categories;

  ProductSuccess({required this.products, required this.categories});
}

class ProductError extends ProductState {
  final String message;
  ProductError(this.message);
}
