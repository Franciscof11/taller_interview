abstract class LoginState {
  final String email;
  final String password;

  LoginState({required this.email, required this.password});
}

class LoginInitialState extends LoginState {
  LoginInitialState({required super.email, required super.password});
}

class LoginLoadingState extends LoginState {
  LoginLoadingState({required super.email, required super.password});
}

class LoginSuccessState extends LoginState {
  LoginSuccessState({required super.email, required super.password});
}

class LoginErrorState extends LoginState {
  final String error;
  LoginErrorState({
    required super.email,
    required super.password,
    required this.error,
  });
}
