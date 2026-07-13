

import 'package:ecommerce/features/Auth/cubit/login_state.dart';
import 'package:ecommerce/features/services/user_services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginCubit extends Cubit<LoginState> {
  final UserServices userServices;

  LoginCubit({required this.userServices}) : super(InitState());

  Future<void> loginCubit({
    required String username,
    required String password,
  }) async {
    emit(LoadingState());

    try {
      final user = await userServices.postLogin(
        username: username,
        password: password,
      );


      emit(SuccessState());
    } catch (e) {
      emit(FailureState(error: e.toString()));
    }
  }
}