import 'package:flutter/material.dart';
import '../models/transaction_model.dart';

class DetailTransactionScreen extends StatelessWidget {
  final TransactionModel transaction;

  const DetailTransactionScreen({
    super.key,
    required this.transaction,
  });

  @override
  Widget build(BuildContext context) {
    final bool isIncome = transaction.type == "Pemasukan";

    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),
      appBar: AppBar(
        backgroundColor: const Color(0xff1565C0),
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text("Detail Transaksi"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: CircleAvatar(
                    radius: 35,
                    backgroundColor:
                        isIncome ? Colors.green.shade50 : Colors.red.shade50,
                    child: Icon(
                      isIncome
                          ? Icons.arrow_downward
                          : Icons.arrow_upward,
                      color: isIncome ? Colors.green : Colors.red,
                      size: 35,
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                buildItem(
                  "Judul",
                  transaction.title,
                ),

                buildItem(
                  "Kategori",
                  transaction.category,
                ),

                buildItem(
                  "Jenis",
                  transaction.type,
                ),

                buildItem(
                  "Nominal",
                  "Rp ${transaction.amount.toStringAsFixed(0)}",
                ),

                buildItem(
                  "Tanggal",
                  transaction.date,
                ),

                buildItem(
                  "Catatan",
                  transaction.note.isEmpty
                      ? "-"
                      : transaction.note,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildItem(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 17,
            ),
          ),
        ],
      ),
    );
  }
}