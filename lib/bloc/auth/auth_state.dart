import 'package:equatable/equatable.dart';

import '../../models/user_model.dart';

abstract class AuthState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {
  final UserModel user;
  AuthSuccess(this.user);
  @override
  List<Object?> get props =>
      [user];
}
class AuthFailed extends AuthState {
  final String message;
  AuthFailed(this.message);
  @override
  List<Object?> get props =>
      [message];

}