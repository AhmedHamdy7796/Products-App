import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class ProductCard extends StatefulWidget {
  final dynamic product;

  const ProductCard({super.key, required this.product});

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  final Dio dio = Dio();

  Future<void> deleteProduct() async {
    try {
      final Response response = await dio.delete(
        'https://dummyjson.com/products/${widget.product['id']}',
      );
      debugPrint(
        'Product Deleted Successfully: ${response.data}',
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Product Deleted Successfully'),
          backgroundColor: Colors.green,
        ),
      );
    } on DioException catch (e) {
      String errorMessage =
          e.response?.data.toString() ??
          e.message.toString();
      debugPrint('Delete Product Failed: $errorMessage');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Delete Product Failed: $errorMessage',
          ),
          backgroundColor: Colors.red,
        ),
      );
    } catch (e) {
      debugPrint('An unexpected error occurred: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'An error occurred. Please try again.',
          ),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.transparent,
          width: 3,
        ),
        borderRadius: BorderRadius.circular(16),
        color: Theme.of(context).cardColor,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Image with Heart Icon
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
                child: Image.network(
                  widget.product['thumbnail'],
                  height: 130,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder:
                      (context, error, stackTrace) =>
                          const Icon(Icons.error),
                ),
              ),
              // Heart Icon
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  padding: EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.favorite_border,
                    size: 20,
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),

          // Product Name
          Padding(
            padding: const EdgeInsets.fromLTRB(
              12,
              8,
              12,
              4,
            ),
            child: Text(
              widget.product['title'],
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: Colors.black,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),

          // Price and Add Button
          Padding(
            padding: const EdgeInsets.fromLTRB(
              12,
              0,
              8,
              12,
            ),
            child: Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "\$${widget.product['price']}",
                  style: TextStyle(
                    color: Color(0xFF6C5CE7),
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: Color(0xFF6C5CE7),
                    shape: BoxShape.circle,
                  ),
                  child: InkWell(
                    onTap: () {
                      deleteProduct();
                    },
                    child: Icon(
                      Icons.delete,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
