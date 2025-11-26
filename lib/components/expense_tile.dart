import 'package:expense_tracker/models/expense_item.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ExpenseTile extends StatelessWidget {
  final ExpenseItem expenseItem;
  const ExpenseTile({super.key, required this.expenseItem});

  String formatDateTime(DateTime dateTime) {
    return DateFormat.yMEd().format(dateTime);
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(expenseItem.name),
      subtitle: Text(formatDateTime(expenseItem.dateTime)),
      trailing: Text('\$${expenseItem.amount}'),
    );
  }
}
