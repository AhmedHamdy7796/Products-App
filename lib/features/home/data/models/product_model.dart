class Product {
  final int? id;
  final String title;
  final String image;
  final double price;
  final String? desc;
  final double? rating;

  Product({
    this.id,
    this.desc,
    this.rating,
    required this.title,
    required this.image,
    required this.price,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      rating: (json['rating'] as num?)?.toDouble(), // Safely cast rating
      desc: json['description'],
      title: json['title'],
      image: json['thumbnail'],
      price: (json['price'] as num).toDouble(), // Safely cast price
    );
  }
}
