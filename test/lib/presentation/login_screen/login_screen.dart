import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test/presentation/login_controller/login_bloc.dart';
import 'package:test/presentation/login_controller/login_state.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<LoginCubit, LoginState>(
        builder: (context, state) {
          switch (state) {
            case LoginInitialState():
              return const Center(child: Text('Login Initial State'));
            case LoginLoadingState():
              return const Center(child: CircularProgressIndicator());
            case LoginSuccessState():
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    if (Platform.isAndroid) const Text('Welcome Android'),
                    if (Platform.isIOS) const Text('Welcome iOS'),
                  ],
                ),
              );
            case LoginErrorState():
              return Center(child: Column(children: [Text(state.error)]));
          }

          return SizedBox.shrink();
        },
      ),
    );
  }
}
