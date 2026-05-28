import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/finance_model.dart';
import '../services/api_service.dart';

class FinanceRepository {
  Future<List<FinanceModel>>
  getFinance() async {
    final response =await http.get(
        Uri.parse(
            "${ApiService.baseUrl}/finance"
        )
    );
    final data =
    jsonDecode(
        response.body
    );
    return List<FinanceModel>.from(
        data.map((x)=>FinanceModel.fromJson(x))
    );
  }
  Future addFinance(FinanceModel finance) async {
    final response = await http.post(

      Uri.parse("${ApiService.baseUrl}/finance"),

      headers: {
        "Content-Type":
        "application/json",
      },

      body:
      jsonEncode({
        "user_id":finance.userId,
        "title":finance.title,
        "amount":finance.amount,
        "type":finance.type,
        "date":finance.date,
      }),
    );
    print(response.body);
    return jsonDecode(
        response.body
    );
  }
  Future updateFinance(
      int id,
      FinanceModel finance
      ) async {
    await http.put(
        Uri.parse("${ApiService.baseUrl}/finance/$id"),
        headers:{
          'Content-Type':
          'application/json'
        },
        body: jsonEncode(finance.toJson())
    );
  }
  Future deleteFinance(
      int id
      ) async {
    await http.delete(
        Uri.parse("${ApiService.baseUrl}/finance/$id")
    );
  }
}