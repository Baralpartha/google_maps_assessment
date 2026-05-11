import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';

import '../../../../domain/repositories/location_repository.dart';



class LocationProvider extends ChangeNotifier {
  final LocationRepository locationRepository;

  LocationProvider(this.locationRepository);

  bool isLoading = false;
  LatLng? currentLocation;
  String? errorMessage;

  Future<void> loadCurrentLocation() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    final result = await locationRepository.getCurrentLocation();

    if (result.isSuccess) {
      currentLocation = result.position;
    } else {
      errorMessage = result.errorMessage;
    }

    isLoading = false;
    notifyListeners();
  }
}