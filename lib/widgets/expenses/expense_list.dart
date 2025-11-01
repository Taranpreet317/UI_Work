import 'package:flutter/material.dart';
import 'package:ui_task/widgets/expenses/expense_list_item.dart';
import '../../models/expensemodel.dart';

class ExpenseList extends StatelessWidget {
  final List<ExpenseModel> expenses;

  const ExpenseList({super.key, required this.expenses});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: expenses.length,
      itemBuilder: (context, index) {
        return ExpenseListItem(expense: expenses[index]);
      },
    );
  }
}
