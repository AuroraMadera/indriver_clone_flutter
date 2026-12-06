import 'dart:io';

import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:indriver_clone_flutter/src/domain/models/user.dart';
import 'package:indriver_clone_flutter/src/domain/utils/Resource.dart';
import 'package:indriver_clone_flutter/src/presentation/utils/BlocFormItem.dart';

class ProfileUpdateState extends Equatable {

  final int id;
  final BlocFormItem name;
  final BlocFormItem lastname;
  final BlocFormItem phone;
  final Resource? response;
  final File? image;
  final GlobalKey<FormState>? formKey;

  const ProfileUpdateState({
    this.id = 0,
    this.name = const BlocFormItem(error: 'Enter the name'),
    this.lastname = const BlocFormItem(error: 'Enter the lastname'),
    this.phone = const BlocFormItem(error: 'Enter the phone'),
    this.formKey,
    this.response,
    this. image
  });

  User toUser() => User(
    name: name.value,
    lastname: lastname.value,
    phone: phone.value
  );

  ProfileUpdateState copyWith({
    int? id,
    BlocFormItem? name,
    BlocFormItem? lastname,
    BlocFormItem? phone,
    File? image,
    GlobalKey<FormState>? formKey,
    Resource? response
  }) {
    return ProfileUpdateState(
      id: id ?? this.id,
      name: name ?? this.name,
      lastname: lastname ?? this.lastname,
      phone: phone ?? this.phone,
      image: image ?? this.image,
      formKey: formKey ?? this.formKey,
      response: response
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    lastname,
    phone,
    formKey,
    response,
    image
  ];

}