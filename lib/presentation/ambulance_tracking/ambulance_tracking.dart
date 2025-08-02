import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_bottom_bar.dart';
import './widgets/driver_contact_widget.dart';
import './widgets/emergency_actions_widget.dart';
import './widgets/map_view_widget.dart';
import './widgets/progress_indicator_widget.dart';
import './widgets/status_card_widget.dart';

class AmbulanceTracking extends StatefulWidget {
  const AmbulanceTracking({super.key});

  @override
  State<AmbulanceTracking> createState() => _AmbulanceTrackingState();
}

class _AmbulanceTrackingState extends State<AmbulanceTracking> {
  int _currentBottomIndex = 0;

  final Map<String, dynamic> _ambulanceData = {
    "id": "AMB-2025-001",
    "status": "En Route",
    "estimatedArrival": "5 min",
    "lastUpdate": "2 min ago",
    "location": {
      "latitude": 23.8103,
      "longitude": 90.4125,
    },
    "route": [
      {"lat": 23.8103, "lng": 90.4125},
      {"lat": 23.8150, "lng": 90.4200},
      {"lat": 23.8200, "lng": 90.4250},
    ],
  };

  final Map<String, dynamic> _driverData = {
    "name": "Ahmed Rahman",
    "phone": "+8801712345678",
    "vehicleNumber": "DHK-1234",
    "rating": 4.8,
    "photo":
        "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&h=150&fit=crop&crop=face",
    "experience": "5 years",
  };

  final Map<String, dynamic> _userLocation = {
    "latitude": 23.8200,
    "longitude": 90.4250,
    "address": "Dhanmondi, Dhaka",
  };

  @override
  void initState() {
    super.initState();
    _startLocationUpdates();
  }

  void _startLocationUpdates() {
    Future.delayed(const Duration(seconds: 30), () {
      if (mounted) {
        setState(() {
          _ambulanceData["lastUpdate"] = "Just now";
          _ambulanceData["estimatedArrival"] = "3 min";
        });
        _startLocationUpdates();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      appBar: CustomAppBar.tracking(
        title: "Tracking Ambulance",
        actions: [
          IconButton(
            onPressed: _refreshLocation,
            icon: CustomIconWidget(
              iconName: 'refresh',
              color: AppTheme.lightTheme.colorScheme.onSurface,
              size: 24,
            ),
            tooltip: 'Refresh Location',
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refreshLocation,
        color: AppTheme.lightTheme.colorScheme.primary,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              SizedBox(height: 2.h),
              MapViewWidget(
                ambulanceData: _ambulanceData,
                userLocation: _userLocation,
                onCenterOnAmbulance: _centerOnAmbulance,
              ),
              SizedBox(height: 3.h),
              StatusCardWidget(
                ambulanceData: _ambulanceData,
                driverData: _driverData,
              ),
              SizedBox(height: 2.h),
              DriverContactWidget(
                driverData: _driverData,
                onCallDriver: _callDriver,
                onMessageDriver: _messageDriver,
              ),
              SizedBox(height: 2.h),
              ProgressIndicatorWidget(
                currentStatus: _ambulanceData["status"] as String,
              ),
              SizedBox(height: 2.h),
              EmergencyActionsWidget(
                onCancelBooking: _cancelBooking,
                onCallEmergency: _callEmergencyServices,
                onShareLocation: _shareLocation,
              ),
              SizedBox(height: 10.h),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomBar(
        currentIndex: _currentBottomIndex,
        onTap: _onBottomNavTap,
        hasActiveBooking: true,
        activeBookingCount: 1,
      ),
    );
  }

  Future<void> _refreshLocation() async {
    HapticFeedback.lightImpact();
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() {
        _ambulanceData["lastUpdate"] = "Just now";
      });

      Fluttertoast.showToast(
        msg: "Location updated",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppTheme.lightTheme.colorScheme.primary,
        textColor: Colors.white,
      );
    }
  }

  void _centerOnAmbulance() {
    HapticFeedback.lightImpact();
    Fluttertoast.showToast(
      msg: "Centered on ambulance location",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppTheme.lightTheme.colorScheme.primary,
      textColor: Colors.white,
    );
  }

  void _callDriver() {
    HapticFeedback.mediumImpact();
    final driverPhone = _driverData["phone"] as String;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppTheme.lightTheme.colorScheme.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: Row(
            children: [
              CustomIconWidget(
                iconName: 'phone',
                color: AppTheme.lightTheme.colorScheme.tertiary,
                size: 24,
              ),
              const SizedBox(width: 12),
              Text(
                "Call Driver",
                style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppTheme.lightTheme.colorScheme.onSurface,
                ),
              ),
            ],
          ),
          content: Text(
            "Calling ${_driverData["name"]}\n$driverPhone",
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurface
                  .withOpacity(0.8),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                "Cancel",
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.secondary,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                Fluttertoast.showToast(
                  msg: "Calling driver...",
                  toastLength: Toast.LENGTH_SHORT,
                  gravity: ToastGravity.BOTTOM,
                  backgroundColor: AppTheme.lightTheme.colorScheme.tertiary,
                  textColor: Colors.white,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.lightTheme.colorScheme.tertiary,
                foregroundColor: Colors.white,
              ),
              child: Text(
                "Call Now",
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _messageDriver() {
    HapticFeedback.lightImpact();
    Fluttertoast.showToast(
      msg: "Opening message to ${_driverData["name"]}",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppTheme.lightTheme.colorScheme.primary,
      textColor: Colors.white,
    );
  }

  void _cancelBooking() {
    HapticFeedback.mediumImpact();
    Fluttertoast.showToast(
      msg: "Booking cancelled successfully",
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppTheme.lightTheme.colorScheme.error,
      textColor: Colors.white,
    );

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.pushNamedAndRemoveUntil(
          context,
          '/home-screen',
          (route) => false,
        );
      }
    });
  }

  void _callEmergencyServices() {
    HapticFeedback.heavyImpact();
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppTheme.lightTheme.colorScheme.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: Row(
            children: [
              CustomIconWidget(
                iconName: 'emergency',
                color: AppTheme.lightTheme.colorScheme.error,
                size: 24,
              ),
              const SizedBox(width: 12),
              Text(
                "Emergency Call",
                style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppTheme.lightTheme.colorScheme.error,
                ),
              ),
            ],
          ),
          content: Text(
            "This will call emergency services (999) immediately. Use only for life-threatening emergencies.",
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurface
                  .withOpacity(0.8),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                "Cancel",
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.secondary,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                Fluttertoast.showToast(
                  msg: "Calling emergency services (999)...",
                  toastLength: Toast.LENGTH_LONG,
                  gravity: ToastGravity.BOTTOM,
                  backgroundColor: AppTheme.lightTheme.colorScheme.error,
                  textColor: Colors.white,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.lightTheme.colorScheme.error,
                foregroundColor: Colors.white,
              ),
              child: Text(
                "Call 999",
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _shareLocation() {
    HapticFeedback.lightImpact();

    // final locationText =
    //     "I'm waiting for ambulance at ${_userLocation["address"]}. "
    //     "Ambulance ${_ambulanceData["id"]} is ${_ambulanceData["estimatedArrival"]} away. "
    //     "Driver: ${_driverData["name"]} (${_driverData["phone"]})";

    Fluttertoast.showToast(
      msg: "Location shared successfully",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppTheme.lightTheme.colorScheme.primary,
      textColor: Colors.white,
    );
  }

  void _onBottomNavTap(int index) {
    setState(() {
      _currentBottomIndex = index;
    });

    switch (index) {
      case 0:
        Navigator.pushNamedAndRemoveUntil(
          context,
          '/home-screen',
          (route) => false,
        );
        break;
      case 1:
        Navigator.pushNamedAndRemoveUntil(
          context,
          '/district-selection',
          (route) => false,
        );
        break;
      case 2:
        Navigator.pushNamedAndRemoveUntil(
          context,
          '/ambulance-booking',
          (route) => false,
        );
        break;
      case 3:
        Navigator.pushNamedAndRemoveUntil(
          context,
          '/booking-history',
          (route) => false,
        );
        break;
    }
  }
}
