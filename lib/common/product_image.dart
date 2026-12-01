import 'package:flutter/material.dart';
import 'app_colors.dart';

class ProductImage extends StatelessWidget {
  final String imageUrl;
  final IconData fallbackIcon;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;

  const ProductImage({
    super.key,
    required this.imageUrl,
    this.fallbackIcon = Icons.checkroom,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.circular(14),
      child: Container(
        color: const Color(0xFFF8FAFC),
        child: Image.network(
          imageUrl,
          width: width ?? double.infinity,
          height: height ?? double.infinity,
          fit: fit,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return Container(
              color: const Color(0xFFE2F0FD),
              child: const Center(
                child: SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.primary),
                ),
              ),
            );
          },
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: const Color(0xFFE2F0FD),
              child: Center(
                child: Icon(fallbackIcon, size: 40, color: AppColors.primary),
              ),
            );
          },
        ),
      ),
    );
  }
}
