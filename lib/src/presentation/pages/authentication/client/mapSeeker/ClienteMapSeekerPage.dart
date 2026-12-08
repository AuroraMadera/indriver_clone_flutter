import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:indriver_clone_flutter/src/presentation/pages/authentication/client/mapSeeker/bloc/ClientMapSeekerBloc.dart';
import 'package:indriver_clone_flutter/src/presentation/pages/authentication/client/mapSeeker/bloc/ClientMapSeekerEvent.dart';
import 'package:indriver_clone_flutter/src/presentation/pages/authentication/client/mapSeeker/bloc/ClientMapSeekerState.dart';
import 'package:indriver_clone_flutter/src/presentation/widgets/GooglePlacesAutoComplete.dart';
import 'package:indriver_clone_flutter/src/presentation/widgets/DefaultButton.dart';

class ClientMapSeekerPage extends StatefulWidget {
  const ClientMapSeekerPage({super.key});

  @override
  State<ClientMapSeekerPage> createState() => _ClientMapSeekerPageState();
}

class _ClientMapSeekerPageState extends State<ClientMapSeekerPage> {

  final TextEditingController pickUpController = TextEditingController();
  final TextEditingController destinationController = TextEditingController();

  @override
  void initState() {
    super.initState();

    context.read<ClientMapSeekerBloc>().add(ClientMapSeekerInitEvent());
    context.read<ClientMapSeekerBloc>().add(FindPosition());
  }

  @override
  void dispose() {
    pickUpController.dispose();
    destinationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<ClientMapSeekerBloc, ClientMapSeekerState>(
        listenWhen: (previous, current) =>
            previous.placemarkData != current.placemarkData,

        listener: (context, state) {
          if (state.placemarkData != null) {
            pickUpController.text = state.placemarkData!.address;

            context.read<ClientMapSeekerBloc>().add(
              OnAutocompletePickUpSelected(
                lat: state.placemarkData!.lat,
                lng: state.placemarkData!.lng,
                pickUpDescription: state.placemarkData!.address
              )
            );
          }
        },

        builder: (context, state) {
          return Stack(
            alignment: Alignment.topCenter,
            children: [
              GoogleMap(
                mapType: MapType.normal,
                initialCameraPosition: state.cameraPosition,
                markers: Set<Marker>.of(state.markers.values),

                onMapCreated: (GoogleMapController controller) {
                  final mapController =
                      context.read<ClientMapSeekerBloc>().controller;

                  if (!mapController.isCompleted) {
                    mapController.complete(controller);
                  }
                },

                onCameraMove: (CameraPosition cameraPosition) {
                  context.read<ClientMapSeekerBloc>().add(
                    OnCameraMove(cameraPosition: cameraPosition)
                  );
                },

                onCameraIdle: () {
                  context.read<ClientMapSeekerBloc>().add(OnCameraIdle());
                },
              ),

              Container(
                height: 120,
                margin: EdgeInsets.only(left: 30, right: 30, top: 30),
                child: _googlePlacesAutocomplete(),
              ),

              _iconMyLocation(),

              Container(
                alignment: Alignment.bottomCenter,
                child: DefaultButton(
                  text: 'REVIEW TRIP',
                  margin: EdgeInsets.only(
                    left: 40,
                    right: 40,
                    bottom: 50,
                  ),
                  onPressed: () {

                    if (state.pickUpLatLng == null ||
                        state.destinationLatLng == null) {

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Select a pick up and destination'
                          ),
                        ),
                      );

                      return;
                    }

                    Navigator.pushNamed(
                      context,
                      'client/map/booking',
                      arguments: {
                        'pickUpLatLng': state.pickUpLatLng,
                        'destinationLatLng': state.destinationLatLng,
                        'pickUpDescription': state.pickUpDescription,
                        'destinationDescription': state.destinationDescription
                      }
                    );
                  },
                ),
              )
            ],
          );
        },
      ),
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

              final lat = double.tryParse(prediction.lat ?? '');
              final lng = double.tryParse(prediction.lng ?? '');

              if (lat != null && lng != null) {

                context.read<ClientMapSeekerBloc>().add(
                  ChangeMapCameraPosition(
                    lat: lat,
                    lng: lng,
                  )
                );

                context.read<ClientMapSeekerBloc>().add(
                  OnAutocompletePickUpSelected(
                    lat: lat,
                    lng: lng,
                    pickUpDescription: prediction.description ?? ''
                  )
                );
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

              final lat = double.tryParse(prediction.lat ?? '');
              final lng = double.tryParse(prediction.lng ?? '');

              if (lat != null && lng != null) {

                context.read<ClientMapSeekerBloc>().add(
                  OnAutocompleteDestinationSelected(
                    lat: lat,
                    lng: lng,
                    destinationDescripcion: prediction.description ?? ''
                  )
                );
              }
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