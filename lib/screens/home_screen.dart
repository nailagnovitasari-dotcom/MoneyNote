import 'package:flutter/material.dart';
import '../models/transaction_model.dart';
import '../database/database_helper.dart';
import 'add_transaction_screen.dart';
import 'detail_transaction_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<TransactionModel> _transactions = [];
  bool _isLoading = true;

  double _totalIncome = 0;
  double _totalExpense = 0;
  double _balance = 0;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);

    final data = await DatabaseHelper.instance.getTransactions();

    double income = 0;
    double expense = 0;

    for (var t in data) {
      if (t.type == 'Pemasukan') {
        income += t.amount;
      } else {
        expense += t.amount;
      }
    }

    setState(() {
      _transactions = data;
      _totalIncome = income;
      _totalExpense = expense;
      _balance = income - expense;
      _isLoading = false;
    });
  }

  Future<void> _refreshAfterAction() async {
    await _loadData();
  }

  void _openAddScreen() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AddTransactionScreen(),
      ),
    );
    _refreshAfterAction();
  }

  void _openDetail(TransactionModel transaction) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            DetailTransactionScreen(transaction: transaction),
      ),
    );
    _refreshAfterAction();
  }

  Widget _buildSummaryCard() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1E88E5), Color(0xFF1565C0)],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Saldo Anda",
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 8),
          Text(
            "Rp ${_balance.toInt()}",
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _incomeExpenseItem(
                  "Pemasukan", _totalIncome, Icons.arrow_downward),
              _incomeExpenseItem(
                  "Pengeluaran", _totalExpense, Icons.arrow_upward),
            ],
          )
        ],
      ),
    );
  }

  Widget _incomeExpenseItem(String title, double value, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: Colors.white, size: 16),
            const SizedBox(width: 4),
            Text(title, style: const TextStyle(color: Colors.white70)),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          "Rp ${value.toInt()}",
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        )
      ],
    );
  }

  Widget _buildTransactionList() {
    if (_transactions.isEmpty) {
      return const Expanded(
        child: Center(
          child: Text(
            "Belum ada transaksi",
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ),
      );
    }

    return Expanded(
      child: ListView.builder(
        itemCount: _transactions.length,
        itemBuilder: (context, index) {
          final transaction = _transactions[index];

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: ListTile(
              onTap: () => _openDetail(transaction),
              leading: CircleAvatar(
                backgroundColor: transaction.type == 'Pemasukan'
                    ? Colors.green
                    : Colors.red,
                child: Icon(
                  transaction.type == 'Pemasukan'
                      ? Icons.arrow_downward
                      : Icons.arrow_upward,
                  color: Colors.white,
                ),
              ),
              title: Text(transaction.title),
              subtitle: Text(transaction.date),
              trailing: Text(
                "Rp ${transaction.amount.toInt()}",
                style: TextStyle(
                  color: transaction.type == 'Pemasukan'
                      ? Colors.green
                      : Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
  backgroundColor: const Color(0xFF1565C0),
  foregroundColor: Colors.white,
  centerTitle: true,
  elevation: 0,
  title: const Text(
    "MoneyNote",
    style: TextStyle(
      fontWeight: FontWeight.bold,
    ),
  ),
),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                _buildSummaryCard(),
                _buildTransactionList(),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddScreen,
        backgroundColor: const Color(0xFF1565C0),
        child: const Icon(Icons.add),
      ),
    );
  }
}