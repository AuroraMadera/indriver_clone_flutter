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
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      if (!mounted) return;
      context.read<ClientMapSeekerBloc>().add(ClientMapSeekerInitEvent());
      context.read<ClientMapSeekerBloc>().add(FindPosition());
    });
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
      body: BlocBuilder<ClientMapSeekerBloc, ClientMapSeekerState>(
        builder: (context, state) {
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
                onCameraIdle: () async {
                  context.read<ClientMapSeekerBloc>().add(OnCameraIdle());
                  pickUpController.text = state.placemarkData?.address ?? '';
                  if(state.placemarkData != null){
                    context.read<ClientMapSeekerBloc>().add(OnAutocompletePickUpSelected(
                      lat: state.placemarkData!.lat,
                      lng: state.placemarkData!.lng,
                      pickUpDescription: state.placemarkData!.address
                    ));
                  }
                  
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
