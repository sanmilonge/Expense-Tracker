import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

final formatter = DateFormat.yMd();
const _uuid = Uuid();

enum Category { food, travel, leisure, work, meat }

const categoryIcon = {
  Category.food: Icons.restaurant,
  Category.travel: Icons.flight_takeoff_outlined,
  Category.leisure: Icons.movie,
  Category.work: Icons.work,
  Category.meat: Icons.set_meal,
};

class Expense {
  Expense({
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
  }) : id = _uuid.v4();

  final String title;
  final double amount;
  final String id;
  final DateTime date;
  final Category category;

  String get formattedDate {
    return formatter.format(date);
  }
}

class ExpenseBucket {
  const ExpenseBucket(this.category, this.expenses);
  final Category category;
  final List<Expense> expenses;

  factory ExpenseBucket.forCategory(
    List<Expense> allExpenses,
    Category category,
  ) {
    return ExpenseBucket(
      category,
      allExpenses.where((expense) => expense.category == category).toList(),
    );
  }

  double get totalExpenses {
    double sum = 0;
    for (final expense in expenses) {
      sum += expense.amount;
    }
    return sum;
  }
}
