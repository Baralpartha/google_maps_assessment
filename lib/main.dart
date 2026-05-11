import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'data/repositories/location_repository_impl.dart';
import 'data/services/location_service.dart';
import 'feature/location/presentation/providers/location_provider.dart';
import 'feature/location/presentation/screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final locationService = LocationService();
    final locationRepository = LocationRepositoryImpl(locationService);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => LocationProvider(locationRepository),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Location Map',
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: const Color(0xFFF5F7FA),
          fontFamily: 'Roboto',
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF2563EB),
          ),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}