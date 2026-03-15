/// BLA-204
import '../../../../ui/states/ride_preference_state.dart';
import '../../../../model/ride_pref/ride_pref.dart';

class HomeViewModel {
  final RidePreferenceState _state;

  HomeViewModel(this._state);

  RidePreference? get currentPreference => _state.selectedPreference;
  List<RidePreference> get history => _state.pastPreferences;

  void selectPreference(RidePreference preference) {
    _state.selectPreference(preference);
  }
}
