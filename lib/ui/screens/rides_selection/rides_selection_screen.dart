/// BLA-205
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../data/repositories/ride/ride_repository.dart';
import '../../states/ride_preference_state.dart';
import 'view_model/ride_selection_model.dart';
import 'widgets/ride_selection_content.dart';

class RidesSelectionScreen extends StatefulWidget {
  const RidesSelectionScreen({super.key});

  @override
  State<RidesSelectionScreen> createState() => _RidesSelectionScreenState();
}

class _RidesSelectionScreenState extends State<RidesSelectionScreen> {
  late RidePreferenceState _ridePreferenceState;

  void _onStateChanged() {
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    _ridePreferenceState = context.read<RidePreferenceState>();
    _ridePreferenceState.addListener(_onStateChanged);
  }

  @override
  void dispose() {
    _ridePreferenceState.removeListener(_onStateChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rideRepository = context.read<RideRepository>();
    final viewModel = RideSelectionViewModel(_ridePreferenceState, rideRepository);
    
    return RideSelectionContent(viewModel: viewModel);
  }
}
