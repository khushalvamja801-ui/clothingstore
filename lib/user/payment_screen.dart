import 'package:flutter/material.dart';
import '../common/app_colors.dart';
import '../common/custom_button.dart';
import '../common/store_database.dart';
import 'order_success_screen.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  int _selectedPaymentMethod = 0; // 0: UPI, 1: Card, 2: Net Banking, 3: COD
  final List<String> _methods = ['UPI', 'Credit/Debit Card', 'Net Banking', 'Cash on Delivery'];
  final StoreDatabase _db = StoreDatabase();

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _db,
      builder: (context, _) {
        final amountToPay = _db.cartTotal > 0 ? _db.cartTotal : 3097.0;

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
                        'Payment',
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
                  // Steps Progress
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildStepItem('1', 'Address', false, true),
                      _buildStepLine(true),
                      _buildStepItem('2', 'Payment', true, false),
                      _buildStepLine(false),
                      _buildStepItem('3', 'Done', false, false),
                    ],
                  ),
                  const SizedBox(height: 28),
                  const Text(
                    'Choose payment method',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Payment options
                  _buildPaymentCard(
                    index: 0,
                    title: 'UPI',
                    subtitle: 'Google Pay, PhonePe, Paytm',
                    icon: Icons.account_balance_wallet_outlined,
                  ),
                  const SizedBox(height: 14),
                  _buildPaymentCard(
                    index: 1,
                    title: 'Credit / Debit card',
                    subtitle: 'Visa, Mastercard, RuPay',
                    icon: Icons.credit_card_outlined,
                  ),
                  const SizedBox(height: 14),
                  _buildPaymentCard(
                    index: 2,
                    title: 'Net banking',
                    subtitle: 'All major Indian banks',
                    icon: Icons.account_balance_outlined,
                  ),
                  const SizedBox(height: 14),
                  _buildPaymentCard(
                    index: 3,
                    title: 'Cash on delivery',
                    subtitle: 'Pay when the order arrives',
                    icon: Icons.money_outlined,
                  ),
                  const SizedBox(height: 24),
                  // Amount to pay summary card
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.borderLight),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Amount to pay',
                              style: TextStyle(color: AppColors.textGrey, fontSize: 14),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'You saved Rs. 300 on this order',
                              style: TextStyle(color: Colors.green.shade600, fontSize: 12, fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                        Text(
                          'Rs. ${amountToPay.toInt()}',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          bottomNavigationBar: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: CustomButton(
              text: 'Pay now',
              onPressed: () {
                final newOrder = _db.placeOrder(
                  customerName: 'Khushal Vamja',
                  phone: '+91 98765 43210',
                  address: '12, Shivalik Residency, Kalawad Road, Rajkot, Gujarat',
                  paymentMethod: _methods[_selectedPaymentMethod],
                );

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => OrderSuccessScreen(order: newOrder)),
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildStepItem(String number, String label, bool isActive, bool isCompleted) {
    return Column(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: isActive || isCompleted ? AppColors.primary : Colors.white,
            shape: BoxShape.circle,
            border: Border.all(
              color: isActive || isCompleted ? AppColors.primary : AppColors.borderLight,
            ),
          ),
          child: Center(
            child: Text(
              number,
              style: TextStyle(
                color: isActive || isCompleted ? Colors.white : AppColors.textGrey,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: isActive ? AppColors.textDark : AppColors.textGrey,
          ),
        ),
      ],
    );
  }

  Widget _buildStepLine(bool isPassed) {
    return Expanded(
      child: Container(
        height: 2,
        margin: const EdgeInsets.symmetric(horizontal: 8),
        color: isPassed ? AppColors.primary : AppColors.borderLight,
      ),
    );
  }

  Widget _buildPaymentCard({
    required int index,
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    final isSelected = _selectedPaymentMethod == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedPaymentMethod = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.borderLight,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFE2F0FD),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: AppColors.primary, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: AppColors.textGrey,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            Radio<int>(
              value: index,
              groupValue: _selectedPaymentMethod,
              activeColor: AppColors.primary,
              onChanged: (val) {
                setState(() {
                  _selectedPaymentMethod = val!;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
