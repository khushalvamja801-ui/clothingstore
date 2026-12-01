import 'package:flutter/material.dart';
import '../common/app_colors.dart';
import '../common/app_images.dart';
import '../common/custom_button.dart';
import '../common/custom_text_field.dart';
import '../common/store_database.dart';

class AdminAddProductScreen extends StatefulWidget {
  const AdminAddProductScreen({super.key});

  @override
  State<AdminAddProductScreen> createState() => _AdminAddProductScreenState();
}

class _AdminAddProductScreenState extends State<AdminAddProductScreen> {
  String _selectedSize = 'L';
  int _selectedColorIndex = 0;
  final TextEditingController _nameController = TextEditingController(text: 'Premium Cotton T-shirt');
  final TextEditingController _priceController = TextEditingController(text: '499');
  final TextEditingController _stockController = TextEditingController(text: '42');

  final List<String> _sizes = ['S', 'M', 'L', 'XL', 'XXL'];
  final List<Color> _colors = [
    AppColors.primary,
    const Color(0xFF1E3A8A),
    const Color(0xFF0F172A),
    Colors.white,
    Colors.red,
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _stockController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Bar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.borderLight, width: 1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: AppColors.textDark),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  const Text(
                    'Add product',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(width: 40),
                ],
              ),
              const SizedBox(height: 24),
              // Dashed Image Upload Box
              Container(
                width: double.infinity,
                height: 130,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.primary, width: 1.5, style: BorderStyle.solid),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: Color(0xFFE2F0FD),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.add, color: AppColors.primary, size: 24),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Upload product images',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      'PNG or JPG, up to 5 images',
                      style: TextStyle(
                        color: AppColors.textGrey,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // Product Name
              CustomTextField(
                label: 'Product name',
                hintText: 'Premium Cotton T-shirt',
                prefixIcon: Icons.checkroom_outlined,
                controller: _nameController,
              ),
              const SizedBox(height: 16),
              // Category
              const Text(
                'Category',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textDark),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.borderLight),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text('Men | Casual wear', style: TextStyle(color: AppColors.textDark, fontSize: 15)),
                    Icon(Icons.keyboard_arrow_down, color: AppColors.textGrey),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Price and Stock row
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      label: 'Price (Rs.)',
                      hintText: '499',
                      prefixIcon: Icons.currency_rupee,
                      controller: _priceController,
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: CustomTextField(
                      label: 'Stock qty',
                      hintText: '42',
                      prefixIcon: Icons.inventory_2_outlined,
                      controller: _stockController,
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              // Available sizes
              const Text(
                'Available sizes',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textDark),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: _sizes.map((size) {
                  final isSelected = _selectedSize == size;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedSize = size;
                      });
                    },
                    child: Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.primary : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: isSelected ? AppColors.primary : AppColors.borderLight,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          size,
                          style: TextStyle(
                            color: isSelected ? Colors.white : AppColors.textDark,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
              // Available colours
              const Text(
                'Available colours',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textDark),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  ...List.generate(_colors.length, (index) {
                    final isSelected = _selectedColorIndex == index;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedColorIndex = index;
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.only(right: 14),
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isSelected ? AppColors.primary : Colors.transparent,
                            width: 2,
                          ),
                        ),
                        child: CircleAvatar(
                          radius: 18,
                          backgroundColor: _colors[index],
                          child: _colors[index] == Colors.white
                              ? Container(
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(color: AppColors.borderLight),
                                  ),
                                )
                              : null,
                        ),
                      ),
                    );
                  }),
                  // Add color button (+)
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.primary, width: 1.5, style: BorderStyle.solid),
                    ),
                    child: const Icon(Icons.add, color: AppColors.primary, size: 20),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              CustomButton(
                text: 'Save product',
                onPressed: () {
                  final title = _nameController.text.isEmpty ? 'New Fashion Item' : _nameController.text;
                  final price = double.tryParse(_priceController.text) ?? 499.0;
                  final stock = int.tryParse(_stockController.text) ?? 20;

                  final newProduct = Product(
                    id: 'p_${DateTime.now().millisecondsSinceEpoch}',
                    title: title,
                    category: 'Men',
                    price: price,
                    stockQty: stock,
                    imageUrl: AppImages.tShirt,
                    description: 'New Arrival | Premium Quality',
                  );

                  StoreDatabase().addProduct(newProduct);

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('$title saved successfully!')),
                  );
                  Navigator.pop(context);
                },
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
