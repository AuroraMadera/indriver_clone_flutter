import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:indriver_clone_flutter/src/domain/useCases/geolocator/GeolocatorUseCases.dart';
import 'ClientMapBookingInfoEvent.dart';
import 'ClientMapBookingInfoState.dart';

class ClientMapBookingInfoBloc extends Bloc<ClientMapBookingInfoEvent, ClientMapBookingInfoState> {

  GeolocatorUseCases geolocatorUseCases;

  ClientMapBookingInfoBloc(this.geolocatorUseCases) : super(ClientMapBookingInfoState()) {

    on<ClientMapBookingInfoInitEvent>((event, emit) {

      Completer<GoogleMapController> controller =
          Completer<GoogleMapController>();

      emit(
        state.copyWith(
          controller: controller,
          pickUpLatLng: event.pickUpLatLng,
          destinationLatLng: event.destinationLatLng,
          pickUpDescription: event.pickUpDescription,
          destinationDescription: event.destinationDescription,
          cameraPosition: CameraPosition(
            target: event.pickUpLatLng,
            zoom: 14
          )
        )
      );
    });

    on<ChangeMapCameraPosition>((event, emit) async {

      GoogleMapController googleMapController =
          await state.controller!.future;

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

  }
}