/// BLA-201
import '../../../model/ride_pref/ride_pref.dart';
import '../../dummy_data.dart';
import 'ride_preference_repository.dart';

class RidePreferenceRepositoryMock extends RidePreferenceRepository {
  final List<RidePreference> _pastPreferences = fakeRidePrefs;

  @override
  List<RidePreference> getPastPreferences() {
    return _pastPreferences;
  }

  @override
  void addPreference(RidePreference preference) {
    _pastPreferences.add(preference);
  }
}
