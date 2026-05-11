import '../../core/utils/location_result.dart';
import '../../domain/repositories/location_repository.dart';
import '../services/location_service.dart';

class LocationRepositoryImpl implements LocationRepository {
  final LocationService locationService;

  LocationRepositoryImpl(this.locationService);

  @override
  Future<LocationResult> getCurrentLocation() async {
    try {
      final location = await locationService.getCurrentLocation();
      return LocationResult.success(location);
    } catch (e) {
      return LocationResult.failure(e.toString().replaceAll('Exception: ', ''));
    }
  }
}