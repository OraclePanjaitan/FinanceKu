import 'package:financeku/models/user_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/finance/finance_bloc.dart';
import '../bloc/finance/finance_event.dart';
import '../bloc/finance/finance_state.dart';

import '../helper/currency_helper.dart';

import '../widgets/finance_card.dart';

import 'add_finance_page.dart';
import 'edit_finance_page.dart';
import 'profile_page.dart';

class HomePage extends StatefulWidget {
  final UserModel user;
  const HomePage({
    super.key,
    required this.user,
  });

  @override
  State<HomePage> createState() =>_HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    context.read<FinanceBloc>().add(LoadFinanceEvent());
  }
  final searchController = TextEditingController();
  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("FinanceKu"),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProfilePage(user:widget.user),
                ),
              );
            },
            icon: const Icon(Icons.person),
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddFinancePage(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: BlocListener<FinanceBloc, FinanceState>(
          listener: (context, state) {
            if (state is FinanceSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Berhasil"),
                  backgroundColor: Colors.green,
                ),
              );
            }
          },
          child: BlocBuilder<FinanceBloc, FinanceState>(
            builder: (context, state) {
              if (state is FinanceLoading) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
              if (state is FinanceLoaded) {
                if (state.data.isEmpty) {
                  return const Center(
                    child: Text("Belum ada catatan"),
                  );
                }

                double income = 0;
                double expense = 0;
                for (var item in state.data) {
                  if (item.type == "income") {
                    income += item.amount;
                  } else {
                    expense += item.amount;
                  }
                }
                final filteredData = state.data.where((item){
                  return item.title
                      .toLowerCase()
                      .contains(searchQuery);
                }).toList();

                return Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            children: [
                              const Text(
                                "Income",
                                style: TextStyle(color: Colors.white),
                              ),
                              Text(
                                CurrencyHelper.formatRupiah(income),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              )
                            ],
                          ),
                          Column(
                            children: [
                              const Text(
                                "Expense",
                                style: TextStyle(color: Colors.white),
                              ),
                              Text(
                                CurrencyHelper.formatRupiah(expense),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    TextField(
                      controller:searchController,
                      onChanged:(value){
                        setState(() {
                          searchQuery=value.toLowerCase();});
                      },
                      decoration:
                      InputDecoration(
                          hintText:"Cari catatan",
                          prefixIcon:const Icon(Icons.search),
                          border: OutlineInputBorder(
                              borderRadius:BorderRadius.circular(12)
                          )
                      ),
                    ),
                    const SizedBox(height:16),
                    Expanded(
                      child:
                      ListView.builder(
                        itemCount: filteredData.length,
                        itemBuilder: (context, index) {
                          final item = filteredData[index];;
                          return FinanceCard(
                            finance: item,
                            onEdit: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => EditFinancePage(finance: item),
                                ),
                              );
                            },
                            onDelete:(){
                              showDialog(
                                  context: context,
                                  builder:(_){
                                    return AlertDialog(
                                      title:const Text("Hapus Data"),
                                      content:
                                      const Text( "Yakin ingin menghapus data?"),
                                      actions:[
                                        TextButton(
                                          onPressed:(){
                                            Navigator.pop(context);
                                          },
                                          child:const Text("Batal" ),
                                        ),
                                        ElevatedButton(
                                          onPressed:(){
                                            context.read<FinanceBloc>().add(
                                                DeleteFinanceEvent(item.id! )
                                            );
                                            Navigator.pop(context);
                                          },
                                          child:const Text("Hapus"),
                                        )]);
                                  });
                            });
                        }),
                    )],
                );
              }
              if (state is FinanceFailed) {
                return Center(
                  child: Text(state.message),
                );
              }
              return const SizedBox();
            },
          ),
        ),
      ),
    );
  }
}