/// BLA-201
import '../../../model/ride_pref/ride_pref.dart';
import '../../../model/ride/ride.dart';
import '../../dummy_data.dart';
import 'ride_repository.dart';

class RideRepositoryMock extends RideRepository {
  @override
  List<Ride> getRidesFor(RidePreference preference) {
    return fakeRides
        .where((ride) =>
            ride.departureLocation == preference.departure &&
            ride.arrivalLocation == preference.arrival &&
            ride.availableSeats >= preference.requestedSeats)
        .toList();
  }
}
