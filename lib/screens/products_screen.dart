import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../widgets/product_card.dart';
import '../models/product_model.dart';
import '../services/api_service.dart';
import '../widgets/main_drawer.dart';
import 'excel_upload_screen.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  int selectedCategoryIndex = 0;
  String searchQuery = "";
  late Future<List<Product>> _productsFuture;

  @override
  void initState() {
    super.initState();
    _productsFuture = ApiService.fetchProducts();
  }

  void _refreshProducts() {
    setState(() {
      _productsFuture = ApiService.fetchProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      drawer: const MainDrawer(),
      appBar: AppBar(
        title: const Text("متجر الإلكترونيات", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: AppColors.primary),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: _buildSearchBar(),
            ),
            _buildCategoryList(),
            const SizedBox(height: 10),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: RefreshIndicator(
                  onRefresh: () async => _refreshProducts(),
                  child: FutureBuilder<List<Product>>(
                    future: _productsFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator(color: AppColors.primary));
                      }
                      if (snapshot.hasError) {
                        return Center(child: Text("خطأ في الاتصال: ${snapshot.error}", style: const TextStyle(color: Colors.redAccent)));
                      }
                      if (!snapshot.hasData || snapshot.data!.isEmpty) {
                        return const Center(child: Text("لا توجد منتجات حالياً", style: TextStyle(color: Colors.white)));
                      }

                      final filteredItems = snapshot.data!.where((p) {
                        final categories = ["الكل", "هواتف", "حواسب", "سماعات", "إكسسوارات"];
                        bool matchesCategory = (selectedCategoryIndex == 0) || (p.category == categories[selectedCategoryIndex]);
                        bool matchesSearch = p.name.toLowerCase().contains(searchQuery.toLowerCase());
                        return matchesCategory && matchesSearch && p.name.isNotEmpty;
                      }).toList();

                      return GridView.builder(
                        itemCount: filteredItems.length,
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 15,
                          crossAxisSpacing: 15,
                          childAspectRatio: 0.82,
                        ),
                        itemBuilder: (context, index) {
                          final product = filteredItems[index];
                          return Stack(
                            children: [
                              ProductCard(
                                name: product.name,
                                price: product.price,
                                stock: product.stock,
                                imageUrl: product.imageUrl,
                              ),
                              Positioned(
                                top: 5,
                                left: 5,
                                child: GestureDetector(
                                  onTap: () => _showDeleteDialog(product.id),
                                  child: Container(
                                    padding: const EdgeInsets.all(4),
                                    decoration: const BoxDecoration(color: Colors.redAccent, shape: BoxShape.circle),
                                    child: const Icon(Icons.close, color: Colors.white, size: 16),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const ExcelUploadScreen()));
        },
        child: const Icon(Icons.upload_file_rounded, color: Colors.black),
      ),
    );
  }

  Widget _buildSearchBar() {
    return TextField(
      onChanged: (value) => setState(() => searchQuery = value),
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: "ابحث في المخزون...",
        prefixIcon: const Icon(Icons.search, color: AppColors.textGrey),
        filled: true,
        fillColor: AppColors.fieldFill,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
      ),
    );
  }

  Widget _buildCategoryList() {
    List<String> categories = ["الكل", "هواتف", "حواسب", "سماعات", "إكسسوارات"];
    return SizedBox(
      height: 38,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () => setState(() => selectedCategoryIndex = index),
            child: Container(
              margin: const EdgeInsets.only(left: 10, right: 5),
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
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  void _showDeleteDialog(String productId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.fieldFill,
        title: const Text("حذف المنتج", style: TextStyle(color: Colors.white)),
        content: const Text("هل أنت متأكد من حذف هذا الجهاز من المخزون؟"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("إلغاء")),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              bool success = await ApiService.deleteProduct(productId);
              if (success) {
                _refreshProducts();
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("فشل في حذف المنتج")),
                );
              }
            },
            child: const Text("حذف", style: TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );
  }
}