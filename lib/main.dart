import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'features/health_tracking/health_provider.dart';
import 'core/app.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HealthProvider()),
      ],
      child: const HealthMateApp(),
    ),
  );
}