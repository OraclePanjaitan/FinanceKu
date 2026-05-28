import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/user_model.dart';
import '../../repositories/auth_repository.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository repo;

  AuthBloc(this.repo) : super(AuthInitial()) {

    on<LoginEvent>((event, emit) async {
      emit(AuthLoading());
      try {
        final result = await repo.login(
          event.email,
          event.password,
        );

        if (result['status'] == true) {
          final user = UserModel.fromJson(result['user']);
          emit(AuthSuccess(user));
        } else {
          emit(AuthFailed(result['message']));
        }
      } catch (e) {
        emit(AuthFailed(e.toString()));
      }
    });

    on<RegisterEvent>((event, emit) async {
      emit(AuthLoading());
      try {
        final result = await repo.register(
          event.name,
          event.email,
          event.password,
        );
        if (result['status'] == true) {
          final user = UserModel.fromJson(result['user']);
          emit(AuthSuccess(user));
        } else {
          emit(AuthFailed(result['message']));
        }
      } catch (e) {
        emit(AuthFailed(e.toString()));
      }
    });

    on<LogoutEvent>((event, emit) async {
      await repo.logout();
      emit(AuthInitial());
    });
  }
}