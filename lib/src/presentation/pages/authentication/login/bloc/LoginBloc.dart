
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:indriver_clone_flutter/src/domain/models/AuthResponse.dart';
import 'package:indriver_clone_flutter/src/domain/useCases/auth/AuthUseCases.dart';
import 'package:indriver_clone_flutter/src/domain/utils/Resource.dart';
import 'package:indriver_clone_flutter/src/presentation/pages/authentication/login/bloc/LoginEvent.dart';
import 'package:indriver_clone_flutter/src/presentation/pages/authentication/login/bloc/LoginState.dart';
import 'package:indriver_clone_flutter/src/presentation/utils/BlocFormItem.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {

  AuthUseCases authUseCases;
  final formKey = GlobalKey<FormState>();

  LoginBloc(this.authUseCases): super(LoginState()) {

   on<LoginInitEvent>((event, emit) async {
    AuthResponse? authResponse = await authUseCases.getUserSession.run();
    print('Auth Response session: ${authResponse?.toJson()}');
    emit(state.copyWith(formKey: formKey));
    if(authResponse != null){
      emit(state.copyWith(
        response: Success(authResponse),
        formKey: formKey
      ));
    }
   });

   on<SaveUserSession>((event, emit) async {
    await authUseCases.saveUserSession.run(event.authResponse);
   });

   on<EmailChanged>((event, emit) {
    emit(
      state.copyWith(
        email: BlocFormItem(
          value: event.email.value,
          error: event.email.value.isEmpty ? 'Enter the email': null
        ),
        formKey: formKey
        )
      );
   });

   
   on<PasswordChanged>((event, emit) {
    emit(
      state.copyWith(
          password: BlocFormItem(
            value: event.password.value,
            error: 
              event.password.value.isEmpty 
              ? 'Enter the password'
              : event.password.value.length < 6
                ? 'minimum 6 characters'
                : null
          ),
          formKey: formKey
        )
      );
   });

   on<FormSubmit>((event, emit) async {
    print('Email: ${state.email.value}');
    
    emit(state.copyWith(
       response: Loading(), 
       formKey: formKey)
    );

    // Await waits for the operation to complete before updating the response state.
    Resource response = await authUseCases.login.run(
      state.email.value,
      state.password.value
    );

    emit(
      state.copyWith(
        response: response,
        formKey: formKey
      )
    );
    
   });
    
  }

}
