import 'package:latlong2/latlong.dart';

class LocationResult {
  final LatLng? position;
  final String? errorMessage;

  LocationResult.success(this.position) : errorMessage = null;

  LocationResult.failure(this.errorMessage) : position = null;

  bool get isSuccess => position != null;
}