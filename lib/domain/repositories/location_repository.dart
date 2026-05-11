import '../../core/utils/location_result.dart';

abstract class LocationRepository {
  Future<LocationResult> getCurrentLocation();
}