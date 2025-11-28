import 'package:flutter/material.dart';
import 'add_expense_screen.dart'; // صفحة إضافة مصروف جديد
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double monthlyIncome = 0; // هنا بخزن المرتب الشهري
  List<Map<String, dynamic>> expenses = []; // هنا بخزن كل المصروفات في ليست

  // دالة بترجع مجموع كل المصروفات اللي اتسجلت
  double get totalExpenses =>
      expenses.fold(0, (sum, item) => sum + item['amount']);

  // نافذة صغيرة (Dialog) لإضافة أو تعديل المرتب
  void _addIncomeDialog() {
    final TextEditingController incomeController =
        TextEditingController(text: monthlyIncome == 0 ? "" : monthlyIncome.toString());
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("إضافة / تعديل مرتب شهري"), // عنوان البوكس
        content: TextField(
          controller: incomeController, // بكتب المرتب هنا
          keyboardType: TextInputType.number, // الكيبورد يفتح أرقام
          decoration: const InputDecoration(
            labelText: "اكتب مرتبك الشهري",
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context), // زر إلغاء
              child: const Text("إلغاء")),
          ElevatedButton(
            onPressed: () {
              if (incomeController.text.isNotEmpty) {
                setState(() {
                  monthlyIncome = double.parse(incomeController.text); // بخزن المرتب
                });
                Navigator.pop(context); // أقفل البوكس
              }
            },
            child: const Text("حفظ"), // زر الحفظ
          ),
        ],
      ),
    );
  }

  // دالة لحذف مصروف معين
  void _deleteExpense(int index) {
    setState(() {
      expenses.removeAt(index); // أشيل العنصر من الليست
    });
  }

  // دالة لتعديل مصروف
  void _editExpense(int index) async {
    final updatedExpense = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AddExpenseScreen(expense: expenses[index]), // بفتح صفحة التعديل
      ),
    );

    if (updatedExpense != null) {
      setState(() {
        expenses[index] = updatedExpense; // أعدل العنصر بعد ما يرجع من الصفحة
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("💰 Expense Tracker"), // عنوان التطبيق فوق
        actions: [
          IconButton(
            onPressed: _addIncomeDialog, // يفتح نافذة إدخال المرتب
            icon: const Icon(Icons.attach_money), // أيقونة الفلوس
            tooltip: "إضافة مرتب شهري",
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0), // مسافة حوالين الصفحة
        child: Column(
          children: [
            // كارت فيه المرتب - مجموع المصروفات - المتبقي
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)), // حواف مدورة
              elevation: 5, // ظل تحت الكارت
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text("Monthly Income: \$${monthlyIncome.toStringAsFixed(2)}",
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    Text("Total Expenses: \$${totalExpenses.toStringAsFixed(2)}",
                        style:
                            const TextStyle(fontSize: 16, color: Colors.red)),
                    Text(
                        "Remaining: \$${(monthlyIncome - totalExpenses).toStringAsFixed(2)}",
                        style: const TextStyle(
                            fontSize: 16, color: Colors.green)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20), // مسافة فاضية

            // هنا بعرض المصروفات اللي المستخدم دخلها
            Expanded(
              child: expenses.isEmpty
                  ? const Center(child: Text("No expenses yet")) // لو مفيش مصروفات
                  : ListView.builder(
                      itemCount: expenses.length, // عدد العناصر
                      itemBuilder: (context, index) {
                        final expense = expenses[index]; // مصروف واحد
                        return ListTile(
                          leading: const Icon(Icons.money_off), // أيقونة قبل العنوان
                          title: Text(expense['category']), // الفئة
                          subtitle: Text(
                            "${expense['note']} \n${expense['date'].day}/${expense['date'].month}/${expense['date'].year}", 
                            // ملاحظة + التاريخ
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                "\$${expense['amount'].toStringAsFixed(2)}", // المبلغ
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                              IconButton(
                                icon: const Icon(Icons.edit, color: Colors.blue),
                                onPressed: () => _editExpense(index), // تعديل
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () => _deleteExpense(index), // حذف
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      // زر دائري لإضافة مصروف جديد
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newExpense = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddExpenseScreen(), // بفتح صفحة إضافة مصروف
            ),
          );
          if (newExpense != null) {
            setState(() {
              expenses.add(newExpense); // أضيف المصروف الجديد
            });
          }
        },
        child: const Icon(Icons.add), // أيقونة الزر
      ),
    );
  }
}