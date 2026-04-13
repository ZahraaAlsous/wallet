import 'package:flutter/material.dart';

class CardMoneyWidget extends StatelessWidget {
  Color color;
  Color colorAmount_Icon;
  Color colorBorder;
  IconData icon;
  String title;
  String amount;
  CardMoneyWidget({
    super.key,
    required this.title,
    required this.amount,
    required this.color,
    required this.colorAmount_Icon,
    required this.colorBorder,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colorBorder),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            amount,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: colorAmount_Icon,
            ),
          ),
          Row(
            children: [
              Text(
                title,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(width: 8),

              Icon(icon, color: colorAmount_Icon),
            ],
          ),
        ],
      ),
    );
  }
}
