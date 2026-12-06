import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart';
import 'package:indriver_clone_flutter/src/domain/models/user.dart';
import 'package:indriver_clone_flutter/src/presentation/pages/profile/update/bloc/ProfileUpdateBloc.dart';
import 'package:indriver_clone_flutter/src/presentation/pages/profile/update/bloc/ProfileUpdateEvent.dart';
import 'package:indriver_clone_flutter/src/presentation/pages/profile/update/bloc/ProfileUpdateState.dart';
import 'package:indriver_clone_flutter/src/presentation/utils/BlocFormItem.dart';
import 'package:indriver_clone_flutter/src/presentation/utils/GalleryOrPhotoDialog.dart';
import 'package:indriver_clone_flutter/src/presentation/widgets/DefaultIconBack.dart';
import 'package:indriver_clone_flutter/src/presentation/widgets/DefaultTextField.dart';

class ProfileUpdateContent extends StatelessWidget {
  
  User? user;
  ProfileUpdateState state;

  ProfileUpdateContent(this.state, this.user);

  @override
  Widget build(BuildContext context) {
    return Form(
      key: state.formKey,
      child: Stack(
        children: [
          Column(
            children: [
              _headerProfile(context),
              const Spacer(),
              _actionProfile(context, 'Update profile', Icons.check),
              const SizedBox(height: 35),
            ],
          ),
          _cardUserInfo(context),
          DefaultIconBack(
            margin: EdgeInsets.only(top: 60, left: 30)
          )
        ],
      ),
    );
  }

  Widget _imageUser(BuildContext context){
    return GestureDetector(
      onTap: () {
      GalleryOrPhotoDialog(
        context,
        () => {context.read<ProfileUpdateBloc>().add(PickImage())},
        () => {context.read<ProfileUpdateBloc>().add(TakePhoto())}
        );
      },
      child: Container(
        width: 115,
        margin: const EdgeInsets.only(top: 15, bottom: 15),
        child: AspectRatio(
        aspectRatio: 1,
        child: ClipOval(
          child: state.image != null 
          ? Image.file(
            state.image!,
            fit: BoxFit.cover,
          )
          : FadeInImage.assetNetwork(
            placeholder: 'assets/img/user_image.png',
            image: user!.image!,
            fit: BoxFit.cover,
            fadeInDuration: const Duration(seconds: 1),
            ),
          ),
        ),
      ),
    );
  }

  Widget _cardUserInfo(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(left: 20, right: 20, top: 150),
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height *0.5,
      child: Card(
        color: Colors.white,
        surfaceTintColor: Colors.white,
        child: Column(
          children: [
            _imageUser(context),
            DefaultTextField(
              text: 'Name', 
              icon: Icons.person, 
              backgroundColor: Colors.grey[200]!,
              margin: EdgeInsets.only(left: 30, right: 30, top:15),
              initialValue: user?.name,
              onChanged: (text){
                context.read<ProfileUpdateBloc>().add(NameChanged(name: BlocFormItem(value: text)));
              },
              validator: (value) {
                return state.name.error;
              },
              ),
            DefaultTextField(
              text: 'Last name', 
              icon: Icons.person_outline, 
              backgroundColor: Colors.grey[200]!,
              margin: EdgeInsets.only(left: 30, right: 30, top:15),
              initialValue: user?.lastname,
              onChanged: (text){
                context.read<ProfileUpdateBloc>().add(LastNameChanged(lastname: BlocFormItem(value: text)));
              },
              validator: (value) {
                return state.lastname.error;
              },
            ),
            DefaultTextField(
              text: 'Phone', 
              icon: Icons.phone,
              backgroundColor: Colors.grey[200]!, 
              margin: EdgeInsets.only(left: 30, right: 30, top:15),
              initialValue: user?.phone,
              onChanged: (text){
                context.read<ProfileUpdateBloc>().add(PhoneChanged(phone: BlocFormItem(value: text)));
              },
              validator: (value) {
                return state.phone.error;
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _actionProfile(BuildContext context, String option, IconData icon) {
    return GestureDetector(
      onTap: (){
        if (state.formKey!.currentState != null){
          if (state.formKey!.currentState!.validate()){
        context.read<ProfileUpdateBloc>().add(FormSubmit());
        }
        }
        else{
          context.read<ProfileUpdateBloc>().add(FormSubmit());
        }
      },
      child: Container(
        margin: const EdgeInsets.only(left: 35, right: 35, top: 15),
        child: ListTile(
          title: Text(
            option,
            style: const TextStyle(
              fontWeight: FontWeight.bold
            ),
          ),
          leading: Container(
            padding: const EdgeInsets.all(10),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color.fromARGB(255, 14, 29, 166),
                  Color.fromARGB(255, 30, 112, 227),
                ],
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
              ),
              borderRadius: BorderRadius.all(Radius.circular(50))
            ),
            child: Icon(
              icon,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  Widget _headerProfile(BuildContext context) {
    return Container(
      alignment: Alignment.topCenter,
      padding: const EdgeInsets.only(top: 70),
      height: MediaQuery.of(context).size.height * 0.4,
      width: MediaQuery.of(context).size.width,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color.fromARGB(255, 12, 38, 145),
            Color.fromARGB(255, 34, 156, 249),
          ],
        ),
      ),
      child: const Text(
        'Update Profile',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 23
        ),
      ),
    );
  }
}