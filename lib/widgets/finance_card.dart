import 'package:flutter/material.dart';

import '../helper/currency_helper.dart';
import '../models/finance_model.dart';

class FinanceCard extends StatelessWidget {
  final FinanceModel finance;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const FinanceCard({
    super.key,
    required this.finance,
    required this.onEdit,
    required this.onDelete,
  });
  @override
  Widget build(BuildContext context) {
    return Card(
      child:
      ListTile(
        title:Text(finance.title),
        subtitle:Text(finance.date),
        trailing:
        Row(
          mainAxisSize:MainAxisSize.min,
          children: [
            Text(
              CurrencyHelper.formatRupiah(finance.amount),

              style: TextStyle(
                color:finance.type=="income"? Colors.green: Colors.red,
                fontWeight:FontWeight.bold,
              ),
            ),
            IconButton(
              onPressed:onEdit,
              icon:const Icon(Icons.edit),
            ),
            IconButton(
              onPressed:onDelete,
              icon: const Icon(
                Icons.delete,
                color: Colors.red,
              ),
            )
          ],
        ),
      ),
    );
  }
}