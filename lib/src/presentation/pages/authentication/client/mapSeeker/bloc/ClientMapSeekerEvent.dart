import 'package:google_maps_flutter/google_maps_flutter.dart';

abstract class ClientMapSeekerEvent {}

class ClientMapSeekerInitEvent extends ClientMapSeekerEvent {}

class FindPosition extends ClientMapSeekerEvent {}

class ChangeMapCameraPosition extends ClientMapSeekerEvent {
  final double lat;
  final double lng;

  ChangeMapCameraPosition({
    required this.lat,
    required this.lng,
  });
}

class OnCameraMove extends ClientMapSeekerEvent{
  CameraPosition cameraPosition;

  OnCameraMove({required this.cameraPosition});
}

class OnCameraIdle extends ClientMapSeekerEvent {}

class OnAutocompletePickUpSelected extends ClientMapSeekerEvent{
  double lat;
  double lng;
  String pickUpDescription;
  OnAutocompletePickUpSelected({ required this.lat, required this.lng, required this.pickUpDescription});
}

class OnAutocompleteDestinationSelected extends ClientMapSeekerEvent{
  double lat;
  double lng;
  String destinationDescripcion;
  OnAutocompleteDestinationSelected({ required this.lat, required this.lng, required this.destinationDescripcion});
}