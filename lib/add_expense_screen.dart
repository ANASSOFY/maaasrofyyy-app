import 'package:flutter/material.dart';

// صفحة إضافة أو تعديل مصروف
class AddExpenseScreen extends StatefulWidget {
  final Map<String, dynamic>? expense; // لو جاي من تعديل، هيمسك بيانات المصروف القديم

  const AddExpenseScreen({super.key, this.expense});

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  final _formKey = GlobalKey<FormState>(); // مفتاح علشان أتحكم في الـ Form
  final TextEditingController amountController = TextEditingController(); // للتحكم في حقل المبلغ
  final TextEditingController noteController = TextEditingController(); // للتحكم في حقل الملاحظات
  String category = "Food"; // الفئة الافتراضية
  DateTime selectedDate = DateTime.now(); // التاريخ الافتراضي: النهاردة

  @override
  void initState() {
    super.initState();
    // لو جايب بيانات من مصروف قديم (تعديل) يملأ الحقول القديمة
    if (widget.expense != null) {
      amountController.text = widget.expense!['amount'].toString(); // المبلغ
      noteController.text = widget.expense!['note']; // الملاحظة
      category = widget.expense!['category']; // الفئة
      selectedDate = widget.expense!['date']; // التاريخ
    }
  }

  // دالة علشان أفتح تقويم وأختار تاريخ
  Future<void> _pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate, // التاريخ اللي ظاهر أول ما أفتح
      firstDate: DateTime(2020), // أقدم تاريخ ينفع أختاره
      lastDate: DateTime(2100), // آخر تاريخ ينفع أختاره
    );
    if (picked != null) {
      setState(() {
        selectedDate = picked; // يخزن التاريخ اللي المستخدم اختاره
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // لو جاي أضيف جديد يكتب إضافة، لو جاي أعدل يكتب تعديل
        title: Text(widget.expense == null ? "إضافة مصروف" : "تعديل مصروف"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0), // مسافة حوالين الصفحة
        child: Form(
          key: _formKey, // مربوط بالـ Form علشان التحقق من القيم
          child: Column(
            children: [
              // حقل المبلغ
              TextFormField(
                controller: amountController,
                keyboardType: TextInputType.number, // يخلي الكيبورد أرقام
                decoration: const InputDecoration(
                  labelText: "المبلغ", // النص اللي فوق الحقل
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value!.isEmpty ? "من فضلك اكتب المبلغ" : null, // لو فاضي يدي رسالة
              ),
              const SizedBox(height: 16),

              // منيو اختيار الفئة
              DropdownButtonFormField<String>(
                value: category, // القيمة الحالية
                items: ["Food", "Transport", "Shopping", "Bills", "Other"]
                    .map((cat) => DropdownMenuItem(
                          value: cat,
                          child: Text(cat), // اسم الفئة
                        ))
                    .toList(),
                onChanged: (val) => setState(() => category = val!), // يغير الفئة
                decoration: const InputDecoration(
                  labelText: "الفئة",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),

              // حقل الملاحظات
              TextFormField(
                controller: noteController,
                decoration: const InputDecoration(
                  labelText: "ملاحظات",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),

              // اختيار التاريخ
              Row(
                children: [
                  Expanded(
                    child: Text(
                      // يعرض التاريخ المختار بشكل نص
                      "التاريخ: ${selectedDate.day}/${selectedDate.month}/${selectedDate.year}",
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: _pickDate, // يفتح التقويم
                    child: const Text("اختيار تاريخ"),
                  ),
                ],
              ),

              const Spacer(), // يسيب مسافة و ينزل الزرار تحت خالص

              // زرار الإضافة أو التعديل
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // لو كل حاجة صح يبني Object للمصروف
                    final expense = {
                      "amount": double.parse(amountController.text), // المبلغ
                      "category": category, // الفئة
                      "note": noteController.text, // الملاحظة
                      "date": selectedDate, // التاريخ
                    };
                    Navigator.pop(context, expense); // يرجع بالبيانات للصفحة اللي قبله
                  }
                },
                child: Text(widget.expense == null ? "إضافة" : "تعديل"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}