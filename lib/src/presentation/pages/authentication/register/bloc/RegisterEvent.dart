
import 'package:indriver_clone_flutter/src/domain/models/AuthResponse.dart';
import 'package:indriver_clone_flutter/src/presentation/utils/BlocFormItem.dart';

abstract class RegisterEvent {}

class RegisterInitEvent extends RegisterEvent {}

class NameChanged extends RegisterEvent {
  final BlocFormItem name;

  NameChanged({required this.name});
}

class LastnameChanged extends RegisterEvent {
  final BlocFormItem lastname;

  LastnameChanged({required this.lastname});
}

class EmailChanged extends RegisterEvent {
  final BlocFormItem email;

  EmailChanged({required this.email});
}

class PhoneChanged extends RegisterEvent {
  final BlocFormItem phone;

  PhoneChanged({required this.phone});
}

class PasswordChanged extends RegisterEvent {
  final BlocFormItem password;

  PasswordChanged({required this.password});
}

class ConfirmPasswordChanged extends RegisterEvent {
  final BlocFormItem confirmPassword;

  ConfirmPasswordChanged({required this.confirmPassword});
}

class SaveUserSession extends RegisterInitEvent {
  final AuthResponse authResponse;
  SaveUserSession({required this.authResponse});
}

class FormSubmit extends RegisterEvent {}
class FormReset extends RegisterEvent {}
