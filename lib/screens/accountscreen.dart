
import 'package:flutter/material.dart';
import '../widgets/common/date_selector.dart';
import '../widgets/common/tab_selector.dart';
import '../widgets/account/balance_card.dart';
import '../widgets/account/amount_cards.dart';
import '../widgets/account/payment_mode_section.dart';
import '../widgets/account/financial_summary.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  String selectedTab = 'Today';
  String selectedDate = 'Tues, 14';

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
          'Account',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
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
            const SizedBox(height: 16),
            const BalanceCard(),
            const SizedBox(height: 16),
            const AmountCards(),
            const SizedBox(height: 16),
            const PaymentModeSection(),
            const SizedBox(height: 16),
            const FinancialSummary(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}