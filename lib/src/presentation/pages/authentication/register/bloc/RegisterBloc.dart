
// Changed to ensure that the email contains the @ symbol,
// the password contains at least 6 characters,
// the passwords match when confirming,
// and the phone number contains only numbers, not letters.
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:indriver_clone_flutter/src/domain/useCases/auth/AuthUseCases.dart';
import 'package:indriver_clone_flutter/src/domain/utils/Resource.dart';
import 'package:indriver_clone_flutter/src/presentation/pages/authentication/register/bloc/RegisterEvent.dart';
import 'package:indriver_clone_flutter/src/presentation/pages/authentication/register/bloc/RegisterState.dart';
import 'package:indriver_clone_flutter/src/presentation/utils/BlocFormItem.dart';

class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {

  AuthUseCases authUseCases;
  final formKey = GlobalKey<FormState>();

  RegisterBloc(this.authUseCases) : super(RegisterState()) {

    on<RegisterInitEvent>((event, emit) {
      emit(state.copyWith(formKey: formKey));
    });

    on<SaveUserSession>((event, emit) async {
    await authUseCases.saveUserSession.run(event.authResponse);
   });

    on<NameChanged>((event, emit) {
      emit(
        state.copyWith(
          name: BlocFormItem(
            value: event.name.value,
            error: event.name.value.trim().isEmpty
                ? 'Enter your first name'
                : null,
          ),
          formKey: formKey,
        ),
      );
    });

    on<LastnameChanged>((event, emit) {
      emit(
        state.copyWith(
          lastname: BlocFormItem(
            value: event.lastname.value,
            error: event.lastname.value.trim().isEmpty
                ? 'Enter your last name'
                : null,
          ),
          formKey: formKey,
        ),
      );
    });

    on<EmailChanged>((event, emit) {
      emit(
        state.copyWith(
          email: BlocFormItem(
            value: event.email.value,
            error: event.email.value.trim().isEmpty
                ? 'Enter your email address'
                : !RegExp(
                    r'^[^\s@]+@[^\s@]+\.[^\s@]+$',
                  ).hasMatch(event.email.value.trim())
                    ? 'Enter a valid email address'
                    : null,
          ),
          formKey: formKey,
        ),
      );
    });

    on<PhoneChanged>((event, emit) {
      emit(
        state.copyWith(
          phone: BlocFormItem(
            value: event.phone.value,
            error: event.phone.value.isEmpty
                ? 'Enter your phone number'
                : !RegExp(r'^[0-9]+$').hasMatch(event.phone.value)
                    ? 'Phone number must contain only numbers'
                    : null,
          ),
          formKey: formKey,
        ),
      );
    });

    on<PasswordChanged>((event, emit) {
      final password = event.password.value;

      emit(
        state.copyWith(
          password: BlocFormItem(
            value: password,
            error: password.isEmpty
                ? 'Enter your password'
                : password.length < 6
                    ? 'Password must contain at least 6 characters'
                    : null,
          ),
          confirmPassword: BlocFormItem(
            value: state.confirmPassword.value,
            error: state.confirmPassword.value.isEmpty
                ? 'Confirm your password'
                : state.confirmPassword.value.length < 6
                    ? 'Password must contain at least 6 characters'
                    : state.confirmPassword.value != password
                        ? 'Passwords do not match'
                        : null,
          ),
          formKey: formKey,
        ),
      );
    });

    on<ConfirmPasswordChanged>((event, emit) {
      emit(
        state.copyWith(
          confirmPassword: BlocFormItem(
            value: event.confirmPassword.value,
            error: event.confirmPassword.value.isEmpty
                ? 'Confirm your password'
                : event.confirmPassword.value.length < 6
                    ? 'Password must contain at least 6 characters'
                    : event.confirmPassword.value != state.password.value
                        ? 'Passwords do not match'
                        : null,
          ),
          formKey: formKey,
        ),
      );
    });

    on<FormSubmit>((event, emit) async {
      print('Name: ${state.name.value}');
      print('LastName: ${state.lastname.value}');
      print('Email: ${state.email.value}');
      print('Phone: ${state.phone.value}');
      emit(state.copyWith(
        response: Loading(),
        formKey: formKey,
      ));
      Resource response = await authUseCases.register.run(state.toUser());
      emit(
        state.copyWith(  
          response: response,
          formKey: formKey,
        )
      );
    });

    on<FormReset>((event, emit) {
      state.formKey?.currentState?.reset();
    });
  }
}
