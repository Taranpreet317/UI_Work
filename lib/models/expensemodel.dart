
class ExpenseModel {
  final String name;
  final String type;
  final String amount;
  final String date;
  final bool isEmployee;
  final String? imageUrl;

  ExpenseModel({
    required this.name,
    required this.type,
    required this.amount,
    required this.date,
    required this.isEmployee,
    this.imageUrl,
  });
}