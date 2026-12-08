import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:indriver_clone_flutter/src/domain/models/PlacemarkData.dart';
import 'package:indriver_clone_flutter/src/domain/useCases/geolocator/GeolocatorUseCases.dart';
import 'package:indriver_clone_flutter/src/presentation/pages/authentication/client/mapSeeker/bloc/ClientMapSeekerEvent.dart';
import 'package:indriver_clone_flutter/src/presentation/pages/authentication/client/mapSeeker/bloc/ClientMapSeekerState.dart';

class ClientMapSeekerBloc extends Bloc<ClientMapSeekerEvent, ClientMapSeekerState> {

  GeolocatorUseCases geolocatorUseCases;

  Completer<GoogleMapController> controller =
      Completer<GoogleMapController>();

  ClientMapSeekerBloc(this.geolocatorUseCases) : super(ClientMapSeekerState()) {

    on<ClientMapSeekerInitEvent>((event, emit) {

      if (controller.isCompleted) {
        controller = Completer<GoogleMapController>();
      }

      emit(
        state.copyWith(
          controller: controller
        )
      );
    });

    on<FindPosition>((event, emit) async {
      Position position = await geolocatorUseCases.findPosition.run();

      add(
        ChangeMapCameraPosition(
          lat: position.latitude,
          lng: position.longitude
        )
      );

      // BitmapDescriptor imageMarker = await geolocatorUseCases.createMarker.run(
      //   'assets/img/location_blue.png'
      // );

      // Marker marker = geolocatorUseCases.getMarker.run(
      //   'MyLocation',
      //   position.latitude,
      //   position.longitude,
      //   'My position',
      //   '',
      //   imageMarker
      // );

      emit(
        state.copyWith(
          position: position,
          // markers: {
          //   marker.markerId: marker
          // }
        )
      );

      print('Position Lat: ${position.latitude}');
      print('Position Lng: ${position.longitude}');
    });

    on<ChangeMapCameraPosition>((event, emit) async {
      GoogleMapController googleMapController = await controller.future;

      await googleMapController.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            target: LatLng(event.lat, event.lng),
            zoom: 13,
            bearing: 0
          )
        )
      );
    });

    on<OnCameraMove>((event, emit) {
      emit(
        state.copyWith(
          cameraPosition: event.cameraPosition
        )
      );
    });

    on<OnCameraIdle>((event, emit) async {
      PlacemarkData? placemarkData =
          await geolocatorUseCases.getPlacemarkData.run(
            state.cameraPosition
          );

      if (placemarkData != null) {
        emit(
          state.copyWith(
            placemarkData: placemarkData
          )
        );
      }
    });

    on<OnAutocompletePickUpSelected>((event, emit) {
      emit(
        state.copyWith(
          pickUpLatLng: LatLng(event.lat, event.lng),
          pickUpDescription: event.pickUpDescription
        )
      );
    });

    on<OnAutocompleteDestinationSelected>((event, emit) {
      emit(
        state.copyWith(
          destinationLatLng: LatLng(event.lat, event.lng),
          destinationDescription: event.destinationDescripcion
        )
      );
    });

  }
}