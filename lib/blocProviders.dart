
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:indriver_clone_flutter/injection.dart';
import 'package:indriver_clone_flutter/src/domain/useCases/auth/AuthUseCases.dart';
import 'package:indriver_clone_flutter/src/domain/useCases/geolocator/GeolocatorUseCases.dart';
import 'package:indriver_clone_flutter/src/domain/useCases/users/UserUseCases.dart';
import 'package:indriver_clone_flutter/src/presentation/pages/authentication/client/home/bloc/ClientHomeBloc.dart';
import 'package:indriver_clone_flutter/src/presentation/pages/authentication/client/mapBookingInfo/bloc/ClientMapBookingInfoBloc.dart';
import 'package:indriver_clone_flutter/src/presentation/pages/authentication/client/mapSeeker/bloc/ClientMapSeekerBloc.dart';
import 'package:indriver_clone_flutter/src/presentation/pages/authentication/login/bloc/LoginBloc.dart';
import 'package:indriver_clone_flutter/src/presentation/pages/authentication/login/bloc/LoginEvent.dart';
import 'package:indriver_clone_flutter/src/presentation/pages/authentication/register/bloc/RegisterBloc.dart';
import 'package:indriver_clone_flutter/src/presentation/pages/authentication/register/bloc/RegisterEvent.dart';
import 'package:indriver_clone_flutter/src/presentation/pages/profile/info/bloc/ProfileBloc.dart';
import 'package:indriver_clone_flutter/src/presentation/pages/profile/info/bloc/ProfileEvent.dart';
import 'package:indriver_clone_flutter/src/presentation/pages/profile/update/bloc/ProfileUpdateBloc.dart';

List<BlocProvider> blocProviders = [

  BlocProvider<LoginBloc>(
    create: (context) => LoginBloc(locator<AuthUseCases>())
      ..add(LoginInitEvent()),
  ),

  BlocProvider<RegisterBloc>(
    create: (context) => RegisterBloc(locator<AuthUseCases>())
      ..add(RegisterInitEvent()),
  ),

  BlocProvider<ClientHomeBloc>(
    create: (context) => ClientHomeBloc(locator<AuthUseCases>()),
  ),

  BlocProvider<ProfileBloc>(
    create: (context) => ProfileBloc(locator<AuthUseCases>())
      ..add(GetUserInfo()),
  ),

  BlocProvider<ProfileUpdateBloc>(
    create: (context) => ProfileUpdateBloc(
      locator<UserUseCases>(),
      locator<AuthUseCases>()
    ),
  ),

  BlocProvider<ClientMapSeekerBloc>(
    create: (context) => ClientMapSeekerBloc(
      locator<GeolocatorUseCases>()
    ),
  ),

  BlocProvider<ClientMapBookingInfoBloc>(
    create: (context) => ClientMapBookingInfoBloc(
      locator<GeolocatorUseCases>()
    ),
  ),

];
