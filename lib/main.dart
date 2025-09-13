import 'package:fitness_time/coch_gum.dart';
import 'package:fitness_time/core/routing/app_routing.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    CochGum(
      appRouting: AppRouting(),
    ),
  );
}
