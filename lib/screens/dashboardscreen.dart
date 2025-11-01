
import 'package:flutter/material.dart';
import 'package:ui_task/screens/accountscreen.dart';
import 'package:ui_task/screens/expensescreen.dart';
import 'package:ui_task/widgets/dashboard/finance_work.dart';
import 'package:ui_task/widgets/dashboard/orders_employes_section.dart';
import '../widgets/dashboard/dashboard_header.dart';
import '../widgets/dashboard/profit_loss_card.dart';


class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFE31E24),
      body: SafeArea(
        child: Column(
          children: [
            const DashboardHeader(),
            const SizedBox(height: 20),
            const ProfitLossCard(),
            const SizedBox(height: 20),
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      FinanceWorkSection(
                        onAccountTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const AccountScreen()),
                        ),
                        onExpensesTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const ExpensesScreen()),
                        ),
                      ),
                      const SizedBox(height: 24),
                      const OrdersEmployeesSection(),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
