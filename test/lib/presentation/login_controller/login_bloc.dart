import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test/presentation/login_controller/login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitialState(email: '', password: ''));

  void login() async {
    emit(LoginLoadingState(email: '', password: ''));

    try {
      await Future.delayed(const Duration(seconds: 2));
      emit(LoginSuccessState(email: 'test@test.com', password: '123456'));
    } catch (e) {
      emit(LoginErrorState(email: '', password: '', error: e.toString()));
    }
  }
}
