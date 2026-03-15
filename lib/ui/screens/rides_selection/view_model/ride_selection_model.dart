/// BLA-205
import '../../../../model/ride/ride.dart';
import '../../../../model/ride_pref/ride_pref.dart';
import '../../../../data/repositories/ride/ride_repository.dart';
import '../../../../ui/states/ride_preference_state.dart';

class RideSelectionViewModel {
  final RidePreferenceState _state;
  final RideRepository _rideRepository;

  RideSelectionViewModel(this._state, this._rideRepository);

  RidePreference get currentPreference => _state.selectedPreference!;

  List<Ride> get matchingRides => _rideRepository.getRidesFor(currentPreference);

  void selectPreference(RidePreference preference) {
    _state.selectPreference(preference);
  }
}
