import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class PaymentModeCard extends StatelessWidget {
  final String title;
  final String amount;
  final Color color;
  final String? svgAsset;
  final IconData? icon;

  const PaymentModeCard({
    super.key,
    required this.title,
    required this.amount,
    required this.color,
    this.svgAsset,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: _buildIcon(),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(fontSize: 12, color: Colors.grey[700]),
                ),
                const SizedBox(height: 4),
                Text(
                  amount,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIcon() {
    if (svgAsset != null) {
      return SvgPicture.asset(svgAsset!, width: 28, height: 28);
    } else {
      return Icon(icon, color: color, size: 28);
    }
  }
}
