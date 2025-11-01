import 'package:flutter/material.dart';

class PaymentModeModel {
  final String title;
  final String amount;
  final Color color;
  final IconData icon;

  PaymentModeModel({
    required this.title,
    required this.amount,
    required this.color,
    required this.icon,
  });
}