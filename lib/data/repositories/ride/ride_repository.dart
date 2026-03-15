/// BLA-201
import '../../../model/ride_pref/ride_pref.dart';
import '../../../model/ride/ride.dart';

abstract class RideRepository {
  List<Ride> getRidesFor(RidePreference preference);
}
