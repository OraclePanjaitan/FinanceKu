import 'package:equatable/equatable.dart';

class UserModel extends Equatable {
  final int id;
  final String name;
  final String email;
  final String createdAt;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.createdAt,
  });

  factory UserModel.fromJson(Map<String,dynamic> json){
    return UserModel(
      id: int.parse(
          json['id'].toString()
      ),
      name: json['name'].toString(),
      email: json['email'].toString(),
      createdAt: json['created_at'].toString(),
    );
  }
  @override
  List<Object?> get props => [
    id,
    name,
    email,
    createdAt,
  ];
}