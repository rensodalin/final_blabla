/// BLA-203
import 'package:flutter/foundation.dart';
import '../../model/ride_pref/ride_pref.dart';
import '../../data/repositories/ride_preference/ride_preference_repository.dart';

class RidePreferenceState extends ChangeNotifier {
  final RidePreferenceRepository _repository;
  RidePreference? _selectedPreference;

  RidePreferenceState({required RidePreferenceRepository repository})
      : _repository = repository;

  RidePreference? get selectedPreference => _selectedPreference;

  List<RidePreference> get pastPreferences => _repository.getPastPreferences();

  void selectPreference(RidePreference preference) {
    if (_selectedPreference != preference) {
      _selectedPreference = preference;
      _repository.addPreference(preference);
      notifyListeners();
    }
  }
}
