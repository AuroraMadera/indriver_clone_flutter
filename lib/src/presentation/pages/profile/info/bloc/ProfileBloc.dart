import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:indriver_clone_flutter/src/domain/models/AuthResponse.dart';
import 'package:indriver_clone_flutter/src/domain/useCases/auth/AuthUseCases.dart';
import 'package:indriver_clone_flutter/src/presentation/pages/profile/info/bloc/ProfileEvent.dart';
import 'package:indriver_clone_flutter/src/presentation/pages/profile/info/bloc/ProfileState.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {

  AuthUseCases authUseCases;

  ProfileBloc(this.authUseCases) : super(ProfileState()) {

    on<GetUserInfo>((event, emit) async {
      AuthResponse? authResponse = await authUseCases.getUserSession.run();

      emit(
        state.copyWith(
          user: authResponse?.user
        )
      );
    });

  }

}