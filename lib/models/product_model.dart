class Product {
  final String id;
  final String name;
  final String price;
  final String stock;
  final String category;
  final String imageUrl;

  Product({required this.id, required this.name, required this.price, required this.stock, required this.category, required this.imageUrl});

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'].toString(),
      name: json['name'] ?? '',
      price: json['price'].toString(),
      stock: json['stock'].toString(),
      category: json['category'] ?? '',
      imageUrl: json['image_url'] ?? 'https://via.placeholder.com/150',
    );
  }
}