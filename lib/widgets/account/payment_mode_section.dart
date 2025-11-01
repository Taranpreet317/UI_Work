import 'package:flutter/material.dart';
import 'payment_mode_card.dart';

class PaymentModeSection extends StatelessWidget {
  const PaymentModeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Payment mode',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Row(
            children: const [
              Expanded(
                child: PaymentModeCard(
                  title: 'Cash',
                  amount: '₹2,50,000',
                  color: Colors.orange,
                  svgAsset: 'assets/icons/Simplification.svg',
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: PaymentModeCard(
                  title: 'UPI',
                  amount: '₹1,50,000',
                  color: Colors.purple,
                  svgAsset: 'assets/icons/Simplification-1.svg',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: const [
              Expanded(
                child: PaymentModeCard(
                  title: 'Card',
                  amount: '₹75,000',
                  color: Colors.pink,
                  svgAsset: 'assets/icons/Simplification-2.svg',
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: PaymentModeCard(
                  title: 'OD',
                  amount: '₹25,000',
                  color: Colors.teal,
                  svgAsset: 'assets/icons/Simplification-3.svg',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
