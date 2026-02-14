class Product {
  final String id;
  final String name;
  final String price;
  final String stock;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.stock,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'].toString(),
      name: json['name'] ?? '',
      price: json['price'].toString(),
      stock: json['stock'].toString(),
    );
  }
}