import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/finance/finance_bloc.dart';
import '../bloc/finance/finance_event.dart';

import '../models/finance_model.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_textfield.dart';

class AddFinancePage extends StatefulWidget{

  const AddFinancePage({
    super.key
  });
  @override
  State<AddFinancePage>createState()=>_AddFinancePageState();
}

class _AddFinancePageState extends State<AddFinancePage>{
  final titleController= TextEditingController();

  final amountController= TextEditingController();
  String type="income";

  @override
  Widget build(BuildContext context){

    return Scaffold(
        appBar:AppBar(
          title:const Text("Tambah Catatan"),
        ),
        body:
        Padding(
            padding:const EdgeInsets.all(20),
            child:
            Column(
                children:[
                  CustomTextField(
                      controller: titleController,
                      hint:"Judul"
                  ),
                  CustomTextField(
                      controller: amountController,
                      hint: "Nominal"
                  ),
                  DropdownButton<String>(
                      value:type,
                      items:[
                        const DropdownMenuItem(
                            value:"income",
                            child: Text("Income")
                        ),
                        const DropdownMenuItem(
                            value:"expense",
                            child:Text("Expense")
                        )
                      ],
                      onChanged:(value){
                        setState(() {type=value!;});
                      }
                  ),

                  const SizedBox(height:20),

                  CustomButton(
                      title:"Simpan",
                      onPressed:(){
                        final data=
                        FinanceModel(
                            userId:1,
                            title: titleController.text,
                            amount:double.parse(amountController.text),
                            type:type,
                            date:DateTime.now().toString()
                        );
                        context.read<FinanceBloc>().add(
                            AddFinanceEvent(data)
                        );
                        Navigator.pop(context);
                      }
                  )
                ]
            )
        )
    );
  }
}