import 'package:hive/hive.dart';
import '../models/expense.dart';

class HiveService {
  static const String boxName = "expenses_box";

  Future<void> addExpense(Expense expense) async {
    final box = await Hive.openBox<Expense>(boxName);
    await box.add(expense);
  }

  Future<List<Expense>> getExpenses() async {
    final box = await Hive.openBox<Expense>(boxName);
    return box.values.toList();
  }

  Future<void> deleteExpense(int index) async {
    final box = await Hive.openBox<Expense>(boxName);
    await box.deleteAt(index);
  }
}
