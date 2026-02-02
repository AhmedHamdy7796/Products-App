import 'package:flutter/material.dart';
import 'package:products/features/home/presentation/screens/products_details_screen.dart';
import 'package:products/features/home/presentation/widgets/product_card_widget.dart';

class ProductsGrid extends StatelessWidget {
  final List<dynamic> products;
  const ProductsGrid({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 0.75,
          ),
      itemCount: products.length,
      itemBuilder: (_, index) {
        return InkWell(
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => ProductsDetailsScreen(
                  product: products[index],
                ),
              ),
            );
          },
          child: ProductCard(product: products[index]),
        );
      },
    );
  }
}
