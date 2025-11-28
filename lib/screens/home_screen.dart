import 'package:flutter/material.dart';
import '../widgets/action_button.dart';
import '../widgets/transaction_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isWeb = MediaQuery.of(context).size.width > 600;
    final contentWidth = isWeb ? 430.0 : double.infinity;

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
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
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
                    const Icon(Icons.notifications_none, size: 30),
                  ],
                ),

                const SizedBox(height: 20),

                // ---------- BALANCE CARD (Exact Match) ----------
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF5B2DE4),
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 8,
                        offset: Offset(2, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Top row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text(
                            "Total Balance",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Icon(
                            Icons.receipt_long,
                            color: Colors.white,
                            size: 26,
                          ),
                        ],
                      ),

                      const SizedBox(height: 15),

                      // Balance amount with small ".32"
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: const [
                          Text(
                            "\$8,945",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(width: 3),
                          Padding(
                            padding: EdgeInsets.only(bottom: 4),
                            child: Text(
                              ".32",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      // Bottom row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text(
                            "Savings: \$5,500",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                "Last 30 days: +\$300 ",
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                ),
                              ),
                              SizedBox(width: 5),
                              Icon(
                                Icons.arrow_forward_ios,
                                size: 12,
                                color: Colors.white,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // ---------- ACTION BUTTONS ----------
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    ActionButton(icon: Icons.sync_alt, label: "Transfer"),
                    ActionButton(icon: Icons.receipt_long, label: "Pay Bills"),
                    ActionButton(icon: Icons.link, label: "Invest"),
                  ],
                ),

                const SizedBox(height: 30),

                // ---------- RECENT TRANSACTIONS TITLE ----------
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "Recent Transactions",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "View All",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.deepPurple,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                // ---------- TRANSACTION LIST ----------
                const TransactionItem(
                  icon: Icons.movie,
                  title: "Netflix Subscription...",
                  subtitle: "Entertainment • Today",
                  amount: "-\$19.99",
                  amountColor: Colors.red,
                ),

                const TransactionItem(
                  icon: Icons.local_cafe,
                  title: "Coffee Shop",
                  subtitle: "Food & Drink • Today",
                  amount: "-\$4.50",
                  amountColor: Colors.red,
                ),

                const TransactionItem(
                  icon: Icons.attach_money,
                  title: "Salary Deposit",
                  subtitle: "Income • Yesterday",
                  amount: "+\$3500.00",
                  amountColor: Colors.green,
                ),

                const TransactionItem(
                  icon: Icons.shopping_cart,
                  title: "Grocery Store",
                  subtitle: "Shopping • Yesterday",
                  amount: "-\$55.80",
                  amountColor: Colors.red,
                ),

                const TransactionItem(
                  icon: Icons.shopping_bag,
                  title: "Amazon Purchase",
                  subtitle: "Shopping • 2 days ago",
                  amount: "-\$120.45",
                  amountColor: Colors.red,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
