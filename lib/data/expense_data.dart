import 'package:expense_tracker/models/expense_item.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ExpenseData extends ChangeNotifier {
  //list of all expenses
  List<ExpenseItem> overallExpenseList = [];

  //get expense list
  List<ExpenseItem> getAllExpenseList() {
    return overallExpenseList;
  }

  //add new expense
  void addNewExpense(ExpenseItem newExpense) {
    overallExpenseList.add(newExpense);

    notifyListeners();
  }

  //delete expense
  void deleteExpense(ExpenseItem expense) {
    overallExpenseList.remove(expense);

    notifyListeners();
  }

  //get weekday (mon, tues, etc) from dateTime object
  String getDayName(DateTime dateTime) {
    List<String> weekdays = [
      "Monday",
      "Tuesday",
      "Wednesday",
      "Thursday",
      "Friday",
      "Saturday",
      "Sunday",
    ];
    return weekdays[dateTime.weekday - 1];
  }

  //get date for start of the week (sunday)
  DateTime startOfWeekDate() {
    //today's date
    DateTime today = DateTime.now();

    DateTime startOfWeek = today;

    //backwards to find sunday
    for (int i = 0; i < 7; i++) {
      if (getDayName(today.subtract(Duration(days: i))) == "Sunday") {
        startOfWeek = today.subtract(Duration(days: i));
      }
    }
    return startOfWeek;
  }

  /*
  convert overall list of expenses into a daily expense summary

  eg.

  overallExpenseList = 
  [
  [food, 2025/01/20, $10],
  [food, 2025/01/20, $20],
  ]
  ->

  DailyExpenseSummary = 
  [
  [2025/01/20, $30]
  ]

   */

  Map<String, double> calculateDailyExpenseSummary() {
    Map<String, double> dailyExpenseSummary = {};

    overallExpenseList.forEach((expense) {
      String date = DateFormat.yMEd().format(expense.dateTime);
      double amount = expense.amount;

      if (dailyExpenseSummary.containsKey(date)) {
        double currentAmount = dailyExpenseSummary[date]!;
        currentAmount += amount;
        dailyExpenseSummary[date] = currentAmount;
      } else {
        dailyExpenseSummary.addAll({date: amount});
      }
    });
    return dailyExpenseSummary;
  }
}
