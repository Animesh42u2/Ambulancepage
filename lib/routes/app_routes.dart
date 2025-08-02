import 'package:flutter/material.dart';
import '../presentation/ambulance_tracking/ambulance_tracking.dart';
import '../presentation/district_selection/district_selection.dart';
import '../presentation/location_permission_onboarding/location_permission_onboarding.dart';
import '../presentation/ambulance_booking/ambulance_booking.dart';
import '../presentation/booking_history/booking_history.dart';
import '../presentation/home_screen/home_screen.dart';

class AppRoutes {
  // TODO: Add your routes here
  static const String initial = '/';
  static const String ambulanceTracking = '/ambulance-tracking';
  static const String districtSelection = '/district-selection';
  static const String locationPermissionOnboarding =
      '/location-permission-onboarding';
  static const String ambulanceBooking = '/ambulance-booking';
  static const String bookingHistory = '/booking-history';
  static const String home = '/home-screen';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const LocationPermissionOnboarding(),
    ambulanceTracking: (context) => const AmbulanceTracking(),
    districtSelection: (context) => const DistrictSelection(),
    locationPermissionOnboarding: (context) =>
        const LocationPermissionOnboarding(),
    ambulanceBooking: (context) => const AmbulanceBooking(),
    bookingHistory: (context) => const BookingHistory(),
    home: (context) => const HomeScreen(),
    // TODO: Add your other routes here
  };
}
