import 'package:flutter/material.dart';

class TransactionCard extends StatelessWidget {
  final String title;
  final String category;
  final String date;
  final double amount;
  final bool isIncome;
  final VoidCallback? onTap;

  const TransactionCard({
    super.key,
    required this.title,
    required this.category,
    required this.date,
    required this.amount,
    required this.isIncome,
    this.onTap,
  });

  IconData getCategoryIcon() {
    switch (category.toLowerCase()) {
      case "makanan":
        return Icons.fastfood_rounded;
      case "transport":
        return Icons.directions_bus_rounded;
      case "belanja":
        return Icons.shopping_bag_rounded;
      case "hiburan":
        return Icons.movie_rounded;
      case "kuliah":
        return Icons.school_rounded;
      default:
        return Icons.account_balance_wallet_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shadowColor: Colors.black12,
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 10,
        ),
        leading: CircleAvatar(
          radius: 24,
          backgroundColor:
              isIncome ? Colors.green.shade50 : Colors.red.shade50,
          child: Icon(
            getCategoryIcon(),
            color: isIncome ? Colors.green : Colors.red,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Text(
          "$category • $date",
          style: const TextStyle(
            color: Colors.grey,
          ),
        ),
        trailing: Text(
          "${isIncome ? "+" : "-"} Rp ${amount.toStringAsFixed(0)}",
          style: TextStyle(
            color: isIncome ? Colors.green : Colors.red,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}