import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../database/database_helper.dart';
import '../models/transaction_model.dart';

class EditTransactionScreen extends StatefulWidget {
  final TransactionModel transaction;

  const EditTransactionScreen({
    super.key,
    required this.transaction,
  });

  @override
  State<EditTransactionScreen> createState() =>
      _EditTransactionScreenState();
}

class _EditTransactionScreenState
    extends State<EditTransactionScreen> {

  final _formKey = GlobalKey<FormState>();

  late TextEditingController titleController;
  late TextEditingController amountController;
  late TextEditingController noteController;

  late String selectedType;
  late String selectedCategory;

  late DateTime selectedDate;

  final List<String> types = [
    "Pemasukan",
    "Pengeluaran",
  ];

  final List<String> categories = [
    "Makanan",
    "Transport",
    "Belanja",
    "Kuliah",
    "Hiburan",
    "Lainnya",
  ];

  @override
  void initState() {
    super.initState();

    titleController =
        TextEditingController(text: widget.transaction.title);

    amountController =
        TextEditingController(
      text: widget.transaction.amount.toString(),
    );

    noteController =
        TextEditingController(
      text: widget.transaction.note,
    );

    selectedType = widget.transaction.type;
    selectedCategory = widget.transaction.category;

    selectedDate =
        DateFormat("dd MMM yyyy").parse(widget.transaction.date);
  }

  Future<void> pickDate() async {

    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2024),
      lastDate: DateTime(2035),
    );

    if (picked != null) {

      setState(() {

        selectedDate = picked;

      });

    }

  }

  Future<void> updateTransaction() async {

    if (!_formKey.currentState!.validate()) {
      return;
    }

    final updated = TransactionModel(

      id: widget.transaction.id,

      title: titleController.text,

      category: selectedCategory,

      type: selectedType,

      amount: double.parse(amountController.text),

      date: DateFormat(
        "dd MMM yyyy",
      ).format(selectedDate),

      note: noteController.text,

    );

    await DatabaseHelper.instance.updateTransaction(
      updated,
    );

    if (!mounted) return;

    Navigator.pop(context, true);

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xffF5F7FB),

      appBar: AppBar(

        backgroundColor: const Color(0xff1565C0),

        foregroundColor: Colors.white,

        centerTitle: true,

        title: const Text(
          "Edit Transaksi",
        ),

      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Form(

          key: _formKey,

          child: Column(

            children: [
                            TextFormField(
                controller: titleController,
                decoration: InputDecoration(
                  labelText: "Judul Transaksi",
                  prefixIcon: const Icon(Icons.edit_note),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Judul tidak boleh kosong";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 18),

              TextFormField(
                controller: amountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Nominal",
                  prefixIcon: const Icon(Icons.payments),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Nominal harus diisi";
                  }

                  if (double.tryParse(value) == null) {
                    return "Nominal tidak valid";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 18),

              DropdownButtonFormField<String>(
                value: selectedType,
                decoration: InputDecoration(
                  labelText: "Jenis Transaksi",
                  prefixIcon: const Icon(Icons.swap_vert),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                items: types.map((item) {
                  return DropdownMenuItem(
                    value: item,
                    child: Text(item),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedType = value!;
                  });
                },
              ),

              const SizedBox(height: 18),

              DropdownButtonFormField<String>(
                value: selectedCategory,
                decoration: InputDecoration(
                  labelText: "Kategori",
                  prefixIcon: const Icon(Icons.category),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                items: categories.map((item) {
                  return DropdownMenuItem(
                    value: item,
                    child: Text(item),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedCategory = value!;
                  });
                },
              ),

              const SizedBox(height: 18),

              InkWell(
                onTap: pickDate,
                borderRadius: BorderRadius.circular(18),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.grey.shade400,
                    ),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.calendar_today),
                      const SizedBox(width: 12),
                      Text(
                        DateFormat("dd MMMM yyyy")
                            .format(selectedDate),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 18),

              TextFormField(
                controller: noteController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: "Catatan",
                  prefixIcon: const Icon(Icons.notes),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
              ),

              const SizedBox(height: 30),
                            SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  onPressed: updateTransaction,
                  icon: const Icon(Icons.save_as),
                  label: const Text(
                    "Update Transaksi",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff1565C0),
                    foregroundColor: Colors.white,
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    titleController.dispose();
    amountController.dispose();
    noteController.dispose();
    super.dispose();
  }
}