import 'package:indriver_clone_flutter/src/domain/useCases/auth/GetUserSessionUseCase.dart';
import 'package:indriver_clone_flutter/src/domain/useCases/auth/LoginUseCase.dart';
import 'package:indriver_clone_flutter/src/domain/useCases/auth/RegisterUseCase.dart';
import 'package:indriver_clone_flutter/src/domain/useCases/auth/SaveUserSessionUserCase.dart';

class AuthUseCases {

LoginUseCase login;
RegisterUseCase register;
SaveUserSessionUserCase saveUserSession;
GetUserSessionUseCase getUserSession;

  AuthUseCases({
    required this.login, 
    required this.register,
    required this.saveUserSession,
    required this.getUserSession
  });

}