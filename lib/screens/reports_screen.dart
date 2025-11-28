import 'package:flutter/material.dart';
import '../widgets/spending_category.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isWeb = MediaQuery.of(context).size.width > 600;
    final contentWidth = isWeb ? 420.0 : double.infinity;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Center(
          child: Container(
            width: contentWidth,
            padding: const EdgeInsets.all(20),
            child: ListView(
              children: [
                // ---------- HEADER ----------
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 22,
                          backgroundColor: Colors.deepPurple,
                          child: Text(
                            "A",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              "Welcome back,",
                              style: TextStyle(color: Colors.grey),
                            ),
                            Text(
                              "Anna Paul",
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const Icon(Icons.notifications_none, size: 28),
                  ],
                ),

                const SizedBox(height: 30),

                const Text(
                  "Monthly Spending Report",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 20),

                // ---------- TOTAL EXPENSE BOX ----------
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 5,
                        offset: Offset(1, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Total Expenses (Last 30 days)",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "-\$1270.00",
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.red,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        "↑ Up 12% from last month",
                        style: TextStyle(color: Colors.red, fontSize: 13),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // ---------- SPENDING BREAKDOWN ----------
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 5,
                        offset: Offset(1, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Spending Breakdown",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),

                      SpendingCategory(
                        category: "Food & Drink",
                        amount: "\$450.00 (35%)",
                        color: Colors.red,
                        percent: 0.35,
                      ),
                      SpendingCategory(
                        category: "Shopping",
                        amount: "\$320.00 (25%)",
                        color: Colors.blue,
                        percent: 0.25,
                      ),
                      SpendingCategory(
                        category: "Housing",
                        amount: "\$280.00 (22%)",
                        color: Colors.orange,
                        percent: 0.22,
                      ),
                      SpendingCategory(
                        category: "Transport",
                        amount: "\$150.00 (12%)",
                        color: Colors.green,
                        percent: 0.12,
                      ),
                      SpendingCategory(
                        category: "Other",
                        amount: "\$70.00 (6%)",
                        color: Colors.grey,
                        percent: 0.06,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
