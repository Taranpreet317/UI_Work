import 'package:flutter/material.dart';
import '../common/menu_item.dart';

class OrdersEmployeesSection extends StatelessWidget {
  const OrdersEmployeesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Orders & Employees',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: const [
            MenuItem(
              title: 'New Order',
              color: Colors.white,
              svgAsset: 'assets/icons/5.svg',
            ),
            MenuItem(
              title: 'Order Limit',
              color: Colors.white,
              svgAsset: 'assets/icons/7.svg',
            ),
            MenuItem(
              title: 'Scan Work',
              color: Colors.white,
              svgAsset: 'assets/icons/6.svg',
            ),
            MenuItem(
              title: 'Salary',
              color: Colors.white,
              svgAsset: 'assets/icons/9.svg',
            ),
            MenuItem(
              title: 'Employees',
              svgAsset: 'assets/icons/8.svg',
              color: Colors.white,
            ),
          ],
        ),
      ],
    );
  }
}
