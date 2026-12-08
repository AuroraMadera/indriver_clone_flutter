import 'package:flutter/material.dart';
import 'package:google_places_flutter/google_places_flutter.dart';
import 'package:google_places_flutter/model/prediction.dart';

class GooglePlacesAutoComplete extends StatelessWidget {

  final TextEditingController controller;
  final String hintText;
  final Function(Prediction prediction) onPlaceSelected;

  const GooglePlacesAutoComplete({
    super.key,
    required this.controller,
    required this.hintText,
    required this.onPlaceSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: GooglePlaceAutoCompleteTextField(
        boxDecoration: BoxDecoration(
          color: Colors.white,
        ) ,
        textEditingController: controller,
        googleAPIKey: "AIzaSyAr_5EzE5ARw76htvTl3cePUkOzR0sy5gg",
        inputDecoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            color: Colors.black
          ),
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
        ),
        debounceTime: 400,
        countries: ["mx"],
        isLatLngRequired: true,
        getPlaceDetailWithLatLng: onPlaceSelected,

        itemClick: (Prediction prediction) {
          controller.text = prediction.description ?? "";
          controller.selection = TextSelection.fromPosition(
            TextPosition(
              offset: prediction.description?.length ?? 0
            )
          );
        },

        seperatedBuilder: Divider(),
        containerHorizontalPadding: 10,

        itemBuilder: (context, index, Prediction prediction) {
          return Container(
            padding: EdgeInsets.all(10),
            child: Row(
              children: [
                Icon(Icons.location_on),
                SizedBox(
                  width: 7,
                ),
                Expanded(
                  child: Text(prediction.description ?? "")
                )
              ],
            ),
          );
        },

        isCrossBtnShown: true,
      ),
    );
  }
}