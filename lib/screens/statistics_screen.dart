import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../database/database_helper.dart';
import '../models/transaction_model.dart';

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});

  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen> {
  List<TransactionModel> transactions = [];

  bool isLoading = true;

  double totalIncome = 0;
  double totalExpense = 0;
  double balance = 0;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final data = await DatabaseHelper.instance.getTransactions();

    double income = 0;
    double expense = 0;

    for (var t in data) {
      if (t.type == "Pemasukan") {
        income += t.amount;
      } else {
        expense += t.amount;
      }
    }

    if (!mounted) return;

    setState(() {
      transactions = data;
      totalIncome = income;
      totalExpense = expense;
      balance = income - expense;
      isLoading = false;
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        loadData();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        loadData();
      }
    });

    if (isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }
        return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),

      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: const Color(0xff1565C0),
        foregroundColor: Colors.white,
        title: const Text(
          "Statistik",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: transactions.isEmpty
          ? const Center(
              child: Text(
                "Belum ada transaksi",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey,
                ),
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withAlpha(18),
                          blurRadius: 12,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),

                    child: Column(
                      children: [

                        const Text(
                          "Statistik Keuangan",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 25),

                        SizedBox(
                          height: 250,
                          child: PieChart(
                            PieChartData(
                              centerSpaceRadius: 60,
                              sectionsSpace: 5,
                              sections: [

                                PieChartSectionData(
                                  value: totalIncome == 0 ? 1 : totalIncome,
                                  color: Colors.green,
                                  radius: 65,
                                  title:
                                      "${((totalIncome / (totalIncome + totalExpense)) * 100).isNaN ? 0 : ((totalIncome / (totalIncome + totalExpense)) * 100).toStringAsFixed(0)}%",
                                  titleStyle: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                PieChartSectionData(
                                  value: totalExpense == 0 ? 1 : totalExpense,
                                  color: Colors.red,
                                  radius: 65,
                                  title:
                                      "${((totalExpense / (totalIncome + totalExpense)) * 100).isNaN ? 0 : ((totalExpense / (totalIncome + totalExpense)) * 100).toStringAsFixed(0)}%",
                                  titleStyle: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 25),

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceEvenly,
                          children: [

                            Row(
                              children: [
                                Container(
                                  width: 15,
                                  height: 15,
                                  decoration: const BoxDecoration(
                                    color: Colors.green,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Text("Pemasukan"),
                              ],
                            ),

                            Row(
                              children: [
                                Container(
                                  width: 15,
                                  height: 15,
                                  decoration: const BoxDecoration(
                                    color: Colors.red,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Text("Pengeluaran"),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withAlpha(18),
                          blurRadius: 12,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),

                    child: Column(
                      children: [

                        ListTile(
                          leading: const Icon(
                            Icons.arrow_downward,
                            color: Colors.green,
                          ),
                          title: const Text("Total Pemasukan"),
                          trailing: Text(
                            "Rp ${totalIncome.toStringAsFixed(0)}",
                            style: const TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        const Divider(),

                        ListTile(
                          leading: const Icon(
                            Icons.arrow_upward,
                            color: Colors.red,
                          ),
                          title: const Text("Total Pengeluaran"),
                          trailing: Text(
                            "Rp ${totalExpense.toStringAsFixed(0)}",
                            style: const TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        const Divider(),

                        ListTile(
                          leading: const Icon(
                            Icons.account_balance_wallet,
                            color: Colors.blue,
                          ),
                          title: const Text("Saldo"),
                          trailing: Text(
                            "Rp ${balance.toStringAsFixed(0)}",
                            style: const TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}