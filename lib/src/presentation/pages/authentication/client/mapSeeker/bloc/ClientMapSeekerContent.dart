import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:indriver_clone_flutter/src/presentation/pages/authentication/client/mapSeeker/bloc/ClientMapSeekerBloc.dart';
import 'package:indriver_clone_flutter/src/presentation/pages/authentication/client/mapSeeker/bloc/ClientMapSeekerEvent.dart';
import 'package:indriver_clone_flutter/src/presentation/pages/authentication/client/mapSeeker/bloc/ClientMapSeekerState.dart';
import 'package:indriver_clone_flutter/src/presentation/widgets/GooglePlacesAutoComplete.dart';

class ClientMapSeekerContent extends StatefulWidget {
  final ClientMapSeekerState state;
  const ClientMapSeekerContent(this.state, {super.key});

  @override
  State<ClientMapSeekerContent> createState() => _ClientMapSeekerContentState();
}

class _ClientMapSeekerContentState extends State<ClientMapSeekerContent> {
  ClientMapSeekerState get state => widget.state;
  final TextEditingController pickUpController = TextEditingController();
  final TextEditingController destinationController = TextEditingController();

  @override
  void dispose() {
    pickUpController.dispose();
    destinationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        GoogleMap(
          mapType: MapType.normal,
          initialCameraPosition: state.cameraPosition,
          markers: Set<Marker>.of(state.markers.values),
          onCameraMove: (CameraPosition cameraPosition){
            context.read<ClientMapSeekerBloc>().add(OnCameraMove(cameraPosition: cameraPosition));
          },
          onCameraIdle: () async{
            context.read<ClientMapSeekerBloc>().add(OnCameraIdle());
            pickUpController.text = state.placemarkData?.address ?? '';
          } ,
          onMapCreated: (GoogleMapController controller) {
            controller.setMapStyle('''
            [
              {
                "elementType": "geometry",
                "stylers": [{"color": "#1d2c4d"}]
              },
              {
                "elementType": "labels.text.fill",
                "stylers": [{"color": "#8ec3b9"}]
              },
              {
                "elementType": "labels.text.stroke",
                "stylers": [{"color": "#1a3646"}]
              },
              {
                "featureType": "administrative.country",
                "elementType": "geometry.stroke",
                "stylers": [{"color": "#4b6878"}]
              },
              {
                "featureType": "administrative.land_parcel",
                "elementType": "labels.text.fill",
                "stylers": [{"color": "#64779e"}]
              },
              {
                "featureType": "administrative.province",
                "elementType": "geometry.stroke",
                "stylers": [{"color": "#4b6878"}]
              },
              {
                "featureType": "landscape.man_made",
                "elementType": "geometry.stroke",
                "stylers": [{"color": "#334e87"}]
              },
              {
                "featureType": "landscape.natural",
                "elementType": "geometry",
                "stylers": [{"color": "#023e58"}]
              },
              {
                "featureType": "poi",
                "elementType": "geometry",
                "stylers": [{"color": "#283d6a"}]
              },
              {
                "featureType": "poi",
                "elementType": "labels.text.fill",
                "stylers": [{"color": "#6f9ba5"}]
              },
              {
                "featureType": "poi",
                "elementType": "labels.text.stroke",
                "stylers": [{"color": "#1d2c4d"}]
              },
              {
                "featureType": "poi.park",
                "elementType": "geometry.fill",
                "stylers": [{"color": "#023e58"}]
              },
              {
                "featureType": "poi.park",
                "elementType": "labels.text.fill",
                "stylers": [{"color": "#3C7680"}]
              },
              {
                "featureType": "road",
                "elementType": "geometry",
                "stylers": [{"color": "#304a7d"}]
              },
              {
                "featureType": "road",
                "elementType": "labels.text.fill",
                "stylers": [{"color": "#98a5be"}]
              },
              {
                "featureType": "road",
                "elementType": "labels.text.stroke",
                "stylers": [{"color": "#1d2c4d"}]
              },
              {
                "featureType": "road.highway",
                "elementType": "geometry",
                "stylers": [{"color": "#2c6675"}]
              },
              {
                "featureType": "road.highway",
                "elementType": "geometry.stroke",
                "stylers": [{"color": "#255763"}]
              },
              {
                "featureType": "road.highway",
                "elementType": "labels.text.fill",
                "stylers": [{"color": "#b0d5ce"}]
              },
              {
                "featureType": "road.highway",
                "elementType": "labels.text.stroke",
                "stylers": [{"color": "#023e58"}]
              },
              {
                "featureType": "transit",
                "elementType": "labels.text.fill",
                "stylers": [{"color": "#98a5be"}]
              },
              {
                "featureType": "transit",
                "elementType": "labels.text.stroke",
                "stylers": [{"color": "#1d2c4d"}]
              },
              {
                "featureType": "transit.line",
                "elementType": "geometry.fill",
                "stylers": [{"color": "#283d6a"}]
              },
              {
                "featureType": "transit.station",
                "elementType": "geometry",
                "stylers": [{"color": "#3a4762"}]
              },
              {
                "featureType": "water",
                "elementType": "geometry",
                "stylers": [{"color": "#0e1626"}]
              },
              {
                "featureType": "water",
                "elementType": "labels.text.fill",
                "stylers": [{"color": "#4e6d70"}]
              }
            ]
            ''');

            if(state.controller != null && !state.controller!.isCompleted){
              state.controller?.complete(controller);
            }
          },
        ),

        Container(
          height: 120,
          margin: EdgeInsets.only(left: 30, right: 30, top: 30),
          child: _googlePlacesAutocomplete(),
        ),
        _iconMyLocation()
      ],
    );
  }

  Widget _googlePlacesAutocomplete() {
    return Card(
      surfaceTintColor: Colors.white,
      child: Column(
        children: [
          GooglePlacesAutoComplete(
            controller: pickUpController,
            hintText: 'Pick up at',
            onPlaceSelected: (prediction) {
              if (prediction != null) {
                context.read<ClientMapSeekerBloc>().add(ChangeMapCameraPosition(
                  lat: double.parse(prediction.lat!),
                  lng: double.parse(prediction.lng!),
                ));
                context.read<ClientMapSeekerBloc>().add(OnAutocompletePickUpSelected(
                  lat: double.parse(prediction.lat!),
                  lng: double.parse(prediction.lng!),
                  pickUpDescription: prediction.description ?? ''
                ));
              }
            }
          ),
          Divider(
            color: Colors.grey[200],
          ),
          GooglePlacesAutoComplete(
            controller: destinationController,
            hintText: 'Drop off at',
            onPlaceSelected: (prediction) {
              context.read<ClientMapSeekerBloc>().add(OnAutocompleteDestinationSelected(
                lat: double.parse(prediction.lat!),
                lng: double.parse(prediction.lng!),
                destinationDescripcion: prediction.description ?? ''
              ));
            }
          ),
        ],
      ),
    );
  }

  Widget _iconMyLocation() {
    return Container(
      margin: EdgeInsets.only(bottom: 25),
      alignment: Alignment.center,
      child: Image.asset(
        'assets/img/location_blue.png',
        width: 50,
        height: 50,
      ),
    );
  }
}
