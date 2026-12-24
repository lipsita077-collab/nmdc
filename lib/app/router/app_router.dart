/*
 * *
 *  * Created by Lipsita Priyadarshinee
 *  * Copyright (c) 2026 All rights reserved.
 *  /
 *
 */

import 'package:go_router/go_router.dart';
import 'package:nmdc/features/dashboard/screens/dashboard_screen.dart';

import '../../features/authentication/screens/login_screen.dart';
import '../../features/vehicle_details/screens/vehicle_date_details.dart';
import '../../features/vehicle_details/screens/vehicle_details.dart';
import 'app_routes.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.dashboard,
    /*redirect: (context, state) {
      final isLoggedIn = AuthService.isLoggedIn;

      if (isLoggedIn && state.matchedLocation == AppRoutes.login) {
        return AppRoutes.dashboard;
      }

      if (!isLoggedIn && state.matchedLocation == AppRoutes.dashboard) {
        return AppRoutes.login;
      }

      return null;
    },*/
    routes: [
      GoRoute(
        path: AppRoutes.login,
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.dashboard,
        name: 'dashboard',
        builder: (context, state) => const DashboardScreen(),
      ),
      GoRoute(
        path: AppRoutes.vehicleDetails,
        name: 'vehicle-details',
        builder: (context, state) {
          final vehicleNumber = state.extra as String;

        return VehicleDetails(
          vehicleNumber: vehicleNumber,
        );},
      ),
      GoRoute(
        path: AppRoutes.vehicleDateWiseDetails,
        name: 'vehicle-date-details',
        builder: (context, state) => const VehicleDateDetails(),
      ),

    ],
  );
}