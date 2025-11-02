import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/expense.dart';

class ExpenseChart extends StatelessWidget {
  final List<Expense> expenses;
  const ExpenseChart({super.key, required this.expenses});

  @override
  Widget build(BuildContext context) {
    if (expenses.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Text('No data to display yet.'),
      );
    }

    final total = expenses.fold<double>(0, (sum, e) => sum + e.amount);
    final grouped = <String, double>{};

    for (var e in expenses) {
      final dateKey = "${e.date.day}/${e.date.month}";
      grouped[dateKey] = (grouped[dateKey] ?? 0) + e.amount;
    }

    return SizedBox(
      height: 200,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: BarChart(
          BarChartData(
            barGroups: grouped.entries.map((e) {
              return BarChartGroupData(
                x: grouped.keys.toList().indexOf(e.key),
                barRods: [
                  BarChartRodData(
                    toY: e.value,
                    color: Colors.indigo,
                    width: 16,
                  ),
                ],
              );
            }).toList(),
            titlesData: FlTitlesData(
              leftTitles: AxisTitles(
                sideTitles: SideTitles(showTitles: false), // Ẩn trục Y
              ),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  getTitlesWidget: (v, meta) {
                    final key = grouped.keys.elementAt(v.toInt());
                    return Text(key, style: const TextStyle(fontSize: 10));
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
