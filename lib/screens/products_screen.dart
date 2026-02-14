import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../core/app_colors.dart';
import '../widgets/product_card.dart';
import 'excel_upload_screen.dart';
import 'settings_screen.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  int selectedCategoryIndex = 0;
  List<Map<String, dynamic>> allProducts = [];
  List<Map<String, dynamic>> displayedProducts = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchProducts();
  }

  Future<void> _fetchProducts() async {
    try {
      var url = Uri.parse("http://192.168.1.XX/hardware_api/get_products.php"); // استبدل IP بجهازك
      var response = await http.get(url);

      if (response.statusCode == 200) {
        List data = json.decode(response.body);
        setState(() {
          allProducts = List<Map<String, dynamic>>.from(data);
          displayedProducts = allProducts;
          _isLoading = false;
        });
      } else {
        throw Exception("فشل في جلب البيانات");
      }
    } catch (e) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("خطأ في الاتصال: $e")),
      );
    }
  }

  void _filterProducts(String query) {
    setState(() {
      displayedProducts = allProducts.where((product) {
        final matchesSearch = product['name'].toLowerCase().contains(query.toLowerCase());
        final categoryList = ["الكل", "هواتف", "حواسب", "سماعات", "إكسسوارات", "أجهزة ألعاب"];
        final selectedCategory = categoryList[selectedCategoryIndex];
        final matchesCategory = (selectedCategory == "الكل") || (product['category'] == selectedCategory);
        return matchesSearch && matchesCategory;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("متجر الإلكترونيات"),
        centerTitle: true,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Directionality(
        textDirection: TextDirection.rtl,
        child: Column(
          children: [
            _buildSearchBar(),
            const SizedBox(height: 20),
            _buildCategoryList(),
            const SizedBox(height: 20),
            Expanded(
              child: displayedProducts.isEmpty
                  ? const Center(child: Text("لا توجد نتائج"))
                  : GridView.builder(
                itemCount: displayedProducts.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 15,
                  crossAxisSpacing: 15,
                  childAspectRatio: 0.8,
                ),
                itemBuilder: (context, index) {
                  return ProductCard(
                    name: displayedProducts[index]['name'],
                    price: displayedProducts[index]['price'],
                    stock: displayedProducts[index]['stock'],
                    imageUrl: displayedProducts[index]['image_url'],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return TextField(
      onChanged: (value) => _filterProducts(value),
      decoration: const InputDecoration(
        hintText: "ابحث عن اسم الجهاز...",
        prefixIcon: Icon(Icons.search),
      ),
    );
  }

  Widget _buildCategoryList() {
    List<String> categories = ["الكل", "هواتف", "حواسب", "سماعات", "إكسسوارات", "أجهزة ألعاب"];
    return SizedBox(
      height: 38,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedCategoryIndex = index;
              });
              _filterProducts("");
            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 8),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: index == selectedCategoryIndex ? AppColors.primary : AppColors.fieldFill,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Text(
                  categories[index],
                  style: TextStyle(
                    color: index == selectedCategoryIndex ? Colors.black : Colors.white,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}