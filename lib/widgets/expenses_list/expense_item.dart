import 'package:expense_tracker/models/expense_model.dart';
import 'package:flutter/material.dart';

class ExpenseItem extends StatelessWidget {
  const ExpenseItem(this.expense, {super.key});
  final Expense expense;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(12),
      splashColor: Theme.of(context).colorScheme.primary.withOpacity(0.1),
      child: Card(
        margin: const EdgeInsets.all(0),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        clipBehavior: Clip.antiAlias,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            children: [
              Text(expense.title, style: TextTheme.of(context).labelLarge),
              const SizedBox(height: 4),
              Row(
                children: [
                  Text(
                    '£${expense.amount.toStringAsFixed(2)}',
                    style: TextTheme.of(context).labelSmall,
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Icon(categoryIcon[expense.category], size: 12),
                      const SizedBox(width: 8),
                      Text(
                        expense.formattedDate,
                        style: TextTheme.of(context).labelSmall,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
