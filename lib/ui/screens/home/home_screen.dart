/// BLA-204
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../states/ride_preference_state.dart';
import 'view_model/home_model.dart';
import 'widgets/home_content.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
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
    final viewModel = HomeViewModel(_ridePreferenceState);
    return Scaffold(
      body: HomeContent(viewModel: viewModel),
    );
  }
}
