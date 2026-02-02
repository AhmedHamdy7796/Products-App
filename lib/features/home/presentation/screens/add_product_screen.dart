import 'package:flutter/material.dart';
import 'package:products/core/widgets/custom_text_field.dart';
import 'package:dio/dio.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final _formKey = GlobalKey<FormState>(); // Add form key
  bool isloading = false;

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _stockController = TextEditingController();
  final TextEditingController _imageUrlController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    _stockController.dispose();
    _imageUrlController.dispose();
    super.dispose();
  }

  Dio dio = Dio();

  Future<void> clearProductDetails() async {
    _titleController.clear();
    _priceController.clear();
    _descriptionController.clear();
    _stockController.clear();
    _imageUrlController.clear();
  }

  Future<void> addProduct() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        isloading = true;
      });
      try {
        final Response response = await dio.post(
          'https://dummyjson.com/products/add',
          data: {
            'title': _titleController.text,
            'description': _descriptionController.text,
            'price': _priceController.text, // Fix: Use .text
            'stock': _stockController.text, // Fix: Use .text
            'category':
                'cars', // Keeping hardcoded for now or add field? User didn't ask for category field update specifically but check is good.
            'thumbnail': _imageUrlController.text,
          },
        );
        debugPrint('Product Added Successfully: ${response.data}');

        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Product Added Successfully'),
            backgroundColor: Colors.green,
          ),
        );
        clearProductDetails();
      } on DioException catch (e) {
        String errorMessage =
            e.response?.data.toString() ?? e.message.toString();
        debugPrint('Add Product Failed: $errorMessage');
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Add Product Failed: $errorMessage'),
            backgroundColor: Colors.red,
          ),
        );
      } catch (e) {
        debugPrint('An unexpected error occurred: $e');
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('An error occurred. Please try again.'),
            backgroundColor: Colors.red,
          ),
        );
      } finally {
        if (mounted) {
          setState(() {
            isloading = false;
          });
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Product'), centerTitle: true),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(10, 20, 10, 0),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  CustomTextField(
                    label: 'Name',
                    hint: 'Add A New Product',
                    controller: _titleController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter product name';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  CustomTextField(
                    label: 'Price',
                    hint: 'Add Product Price',
                    controller: _priceController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter price';
                      }
                      if (double.tryParse(value) == null) {
                        return 'Please enter a valid number';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),

                  CustomTextField(
                    label: 'Description',
                    hint: 'Add Product Description',
                    controller: _descriptionController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter description';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),

                  CustomTextField(
                    label: 'Stock',
                    hint: 'Add Product Quantity',
                    controller: _stockController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter stock';
                      }
                      if (int.tryParse(value) == null) {
                        return 'Please enter a valid number';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),

                  CustomTextField(
                    label: 'Image URL',
                    hint: 'Add Product Image URL',
                    controller: _imageUrlController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter image URL';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 50),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF5A009D),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      shadowColor: Colors.transparent,
                      elevation: 0,
                      minimumSize: Size(double.infinity, 55),
                    ),
                    onPressed: () {
                      addProduct();
                    },
                    child: isloading
                        ? Center(
                            child: CircularProgressIndicator(
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            'Add Product',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
