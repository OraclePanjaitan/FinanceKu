import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/finance/finance_bloc.dart';
import '../bloc/finance/finance_event.dart';

import '../models/finance_model.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_textfield.dart';

class EditFinancePage extends StatefulWidget {

  final FinanceModel finance;

  const EditFinancePage({
    super.key,
    required this.finance,
  });

  @override
  State<EditFinancePage> createState() =>_EditFinancePageState();
}

class _EditFinancePageState extends State<EditFinancePage>{

  late TextEditingController titleController;
  late TextEditingController amountController;
  late String type;
  
  @override
  void initState() {
    super.initState();
    titleController=TextEditingController(text:widget.finance.title,);
    amountController=TextEditingController(text:widget.finance.amount.toString(),);
    type=widget.finance.type;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title:const Text("Edit Catatan"),
      ),
      body:
      Padding(
        padding:const EdgeInsets.all(20),
        child:
        Column(
          children: [
            CustomTextField(
              controller:titleController,
              hint:"Judul",
            ),
            CustomTextField(
              controller:amountController,
              hint:"Nominal",
            ),
            DropdownButton<String>(
              value:type,
              items: const [
                DropdownMenuItem(
                  value:"income",
                  child:Text("Income"),
                ),

                DropdownMenuItem(
                  value:"expense",
                  child:Text("Expense"),
                )
              ],
              onChanged:(value){
                setState(() {
                  type=value!;
                });
              },
            ),

            const SizedBox(height:20),

            CustomButton(
              title:"Update",
              onPressed:(){
                final data=FinanceModel(
                  id:widget.finance.id,
                  userId:widget.finance.userId,
                  title:titleController.text,
                  amount:double.parse(amountController.text),
                  type:type,
                  date:widget.finance.date,
                );
                context.read<FinanceBloc>().add(
                  UpdateFinanceEvent(
                    widget.finance.id!,
                    data,),
                );
                Navigator.pop(context);
              },
            )
          ],
        ),
      ),
    );
  }
}