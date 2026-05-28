class FinanceModel {

  int? id;
  int userId;
  String title;
  double amount;
  String type;
  String date;

  FinanceModel({
    this.id,
    required this.userId,
    required this.title,
    required this.amount,
    required this.type,
    required this.date,

  });

  factory FinanceModel.fromJson( Map<String,dynamic> json ){
    return FinanceModel(
      id: json['id'] != null ? int.tryParse( json['id'].toString() ) : null,
      userId:json['user_id'] != null ? int.tryParse(json['user_id'].toString()) ?? 0 : 0,

      title:json['title']?.toString() ?? "",
      amount: double.tryParse( json['amount'] .toString() ) ?? 0,
      type: json['type'] ?.toString() ?? "",
      date: json['date'] ?.toString() ?? "",
    );
  }
  Map<String,dynamic> toJson(){
    return {
      "user_id": userId,
      "title": title,
      "amount": amount,
      "type": type,
      "date": date,
    };
  }
}