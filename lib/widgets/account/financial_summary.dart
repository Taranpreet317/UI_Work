import 'package:flutter/material.dart';
import 'summary_card.dart';

class FinancialSummary extends StatelessWidget {
  const FinancialSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Financial Summary',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Row(
            children: const [
              Expanded(
                child: SummaryCard(
                  title: 'Orders',
                  amount: '₹4,90,000',
                  color: Colors.blue,
                  svgAsset: 'assets/icons/Simplification-4.svg',
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: SummaryCard(
                  title: 'Advances',
                  amount: '₹60,000',
                  color: Colors.green,
                  svgAsset: 'assets/icons/Simplification-5.svg',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
