import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../screens/product_details_screen.dart';

class ProductCard extends StatelessWidget {
  final String name;
  final String price;
  final String stock;
  final String imageUrl; // أضفنا متغير لرابط الصورة

  const ProductCard({
    super.key,
    required this.name,
    required this.price,
    required this.stock,
    required this.imageUrl, // يجب تمرير الرابط عند استدعاء البطاقة
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                ProductDetailsScreen(name: name, price: price, stock: stock),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.fieldFill,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.white10),
        ),
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // عرض الصورة من الرابط
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  imageUrl,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  // في حالة فشل تحميل الصورة أو كان الرابط فارغاً تظهر أيقونة بديلة
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: AppColors.background,
                    width: double.infinity,
                    child: const Icon(Icons.devices,
                        color: AppColors.primary, size: 40),
                  ),
                  // مؤشر تحميل أثناء جلب الصورة
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return const Center(
                        child: CircularProgressIndicator(strokeWidth: 2));
                  },
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              name,
              style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 13),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "$price ر.س",
                  style: const TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                      fontSize: 12),
                ),
                Text(
                  "مخزون: $stock",
                  style: const TextStyle(
                      color: AppColors.textGrey, fontSize: 10),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}