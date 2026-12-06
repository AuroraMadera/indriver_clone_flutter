import 'package:equatable/equatable.dart';
import 'package:indriver_clone_flutter/src/domain/models/user.dart';

class ProfileState extends Equatable{
  final User? user;

  ProfileState({this.user});

  ProfileState copyWith({
    User? user
  }) {
    return ProfileState(
      user: user
      );
  }

  @override
  List<Object?> get props => throw UnimplementedError();
}