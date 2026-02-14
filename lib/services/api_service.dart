import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

class ApiService {
  static Future<List<Product>> fetchProducts() async {
    final response = await http.get(
        Uri.parse("http://10.0.2.2:8080/hardware_api/get_products.php")    );

    if (response.statusCode == 200) {
      List data = json.decode(response.body);
      return data.map((item) => Product.fromJson(item)).toList();
    } else {
      throw Exception("فشل في جلب المنتجات");
    }
  }

  static Future<bool> deleteProduct(String id) async {
    final response = await http.post(
      Uri.parse("http://10.0.2.2:8080/hardware_api/delete_product.php"),
      body: {"id": id},
    );

    if (response.statusCode == 200) {
      final result = json.decode(response.body);
      return result["status"] == "success";
    } else {
      return false;
    }
  }
}