import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'bloc/ClientMapBookingInfoBloc.dart' as bookingBloc;
import 'bloc/ClientMapBookingInfoState.dart';
import 'bloc/ClientMapBookingInfoEvent.dart';
import 'ClientMapBookinginfoContent.dart' as bookingContent;

class ClientMapBookingInfoPage extends StatefulWidget {
  const ClientMapBookingInfoPage({super.key});

  @override
  State<ClientMapBookingInfoPage> createState() =>
      _ClientMapBookingInfoPageState();
}

class _ClientMapBookingInfoPageState
    extends State<ClientMapBookingInfoPage> {

  late final ClientMapBookingInfoState initialState;

  @override
  void initState() {
    super.initState();

    initialState =
        context.read<bookingBloc.ClientMapBookingInfoBloc>().state;

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {

      if (!mounted) return;

      Map<String, dynamic> arguments =
          ModalRoute.of(context)?.settings.arguments
              as Map<String, dynamic>;

      LatLng pickUpLatLng = arguments['pickUpLatLng'];
      LatLng destinationLatLng = arguments['destinationLatLng'];

      String pickUpDescription = arguments['pickUpDescription'];
      String destinationDescription = arguments['destinationDescription'];

      context.read<bookingBloc.ClientMapBookingInfoBloc>().add(
        ClientMapBookingInfoInitEvent(
          pickUpLatLng: pickUpLatLng,
          destinationLatLng: destinationLatLng,
          pickUpDescription: pickUpDescription,
          destinationDescription: destinationDescription
        )
      );

      print('pickUpLatLng: ${pickUpLatLng.toJson()}');
      print('destinationLatLng: ${destinationLatLng.toJson()}');
      print('pickUpDescription: $pickUpDescription');
      print('destinationDescription: $destinationDescription');
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: BlocBuilder<
          bookingBloc.ClientMapBookingInfoBloc,
          ClientMapBookingInfoState>(
        builder: (context, state) {

          if (state.controller == null ||
              state.controller == initialState.controller) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          return bookingContent.ClientMapBookingInfoContent(state);
        },
      ),
    );
  }
}