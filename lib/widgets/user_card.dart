import 'package:flutter/material.dart';

class BalanceCard extends StatelessWidget {
  const BalanceCard({super.key, required this.amount});

  final String amount;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(25),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: LinearGradient(
          colors: [Color(0xFF00695C), Color(0xFF009688), Color(0xFF43A047)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            blurRadius: 15,
            color: Colors.black26,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            'Overall, you owe',
            style: TextStyle(color: Colors.white70, fontSize: 18),
          ),

          SizedBox(height: 10),

          Text(
            amount,
            style: TextStyle(
              color: Colors.orange.shade300,
              fontWeight: FontWeight.bold,
              fontSize: 38,
            ),
          ),

          SizedBox(height: 8),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.trending_down, color: Colors.white),
              SizedBox(width: 6),

              Text('No expenses yet', style: TextStyle(color: Colors.white70)),
            ],
          ),
        ],
      ),
    );
  }
}
