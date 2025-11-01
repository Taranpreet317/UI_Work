import 'package:flutter/material.dart';
import 'package:ui_task/models/expensemodel.dart';
import '../widgets/common/date_selector.dart';
import '../widgets/common/tab_selector.dart';
import '../widgets/expenses/daily_expenses_card.dart';
import '../widgets/expenses/expense_search_filters.dart';
import '../widgets/expenses/expense_list.dart';

class ExpensesScreen extends StatefulWidget {
  const ExpensesScreen({super.key});

  @override
  State<ExpensesScreen> createState() => _ExpensesScreenState();
}

class _ExpensesScreenState extends State<ExpensesScreen> {
  String selectedTab = 'Today';
  String selectedDate = 'Tues, 14';

  final List<ExpenseModel> expenses = [
    ExpenseModel(
      name: 'Sodham (Tailor)',
      type: 'Daily Payment',
      amount: '₹5000 (UP)',
      date: '11 Oct 2025',
      isEmployee: true,
    ),
    ExpenseModel(
      name: 'Tea Expenses',
      type: '',
      amount: '₹5000 (UP)',
      date: '11 Oct 2025',
      isEmployee: false,
    ),
    ExpenseModel(
      name: 'Sodham (Tailor)',
      type: 'Daily Payment',
      amount: '₹5000 (UP)',
      date: '11 Oct 2025',
      isEmployee: true,
    ),
    ExpenseModel(
      name: 'Tea Expenses',
      type: '',
      amount: '₹5000 (UP)',
      date: '11 Oct 2025',
      isEmployee: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Expenses',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
      ),
      body: Column(
        children: [
          DateSelector(
            selectedDate: selectedDate,
            onDateSelected: (date) => setState(() => selectedDate = date),
          ),
          TabSelector(
            selectedTab: selectedTab,
            tabs: const ['Today', 'Month', 'Year', 'Overall'],
            onTabSelected: (tab) => setState(() => selectedTab = tab),
          ),
          const DailyExpensesCard(amount: '₹20,000'),
          const ExpenseSearchFilters(),
          Expanded(child: ExpenseList(expenses: expenses)),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Color(0xFFE31E24),
        child: const Icon(Icons.add, color: Colors.white),
        shape: CircleBorder(side: BorderSide(color: Colors.white)),
      ),
    );
  }
}
