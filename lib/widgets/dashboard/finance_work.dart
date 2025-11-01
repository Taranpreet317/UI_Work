import 'package:flutter/material.dart';
import '../common/menu_item.dart';

class FinanceWorkSection extends StatelessWidget {
  final VoidCallback? onAccountTap;
  final VoidCallback? onExpensesTap;

  const FinanceWorkSection({super.key, this.onAccountTap, this.onExpensesTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Finance & Work',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            MenuItem(
              title: 'Account',
              svgAsset: 'assets/icons/1.svg',
              onTap: onAccountTap,
              color: Colors.white,
            ),
            MenuItem(
              title: 'Expenses',
              svgAsset: 'assets/icons/2.svg',
              onTap: onExpensesTap,
              color: Colors.white,
            ),
            const MenuItem(
              title: 'Late Work',
              color: Colors.white,
              svgAsset: 'assets/icons/3.svg',
            ),
            const MenuItem(
              title: 'Order List',
              color: Colors.white,
              svgAsset: 'assets/icons/5.svg',
            ),
            const MenuItem(
              title: 'Ready Packet',
              color: Colors.white,
              svgAsset: 'assets/icons/4.svg',
            ),
          ],
        ),
      ],
    );
  }
}
