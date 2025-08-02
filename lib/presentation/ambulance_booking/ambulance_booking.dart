import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/additional_notes_card.dart';
import './widgets/ambulance_type_selector.dart';
import './widgets/booking_action_buttons.dart';
import './widgets/medical_priority_selector.dart';
import './widgets/patient_information_card.dart';
import './widgets/pickup_location_card.dart';

class AmbulanceBooking extends StatefulWidget {
  const AmbulanceBooking({super.key});

  @override
  State<AmbulanceBooking> createState() => _AmbulanceBookingState();
}

class _AmbulanceBookingState extends State<AmbulanceBooking> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  String? _selectedRelationship;
  MedicalPriority? _selectedPriority;
  AmbulanceType? _selectedAmbulanceType;
  bool _isLoading = false;
  String _currentAddress = "Dhanmondi 32, Dhaka 1209, Bangladesh";

  // Mock booking data for demonstration
  final List<Map<String, dynamic>> mockBookings = [
    {
      "id": "AMB001",
      "patientName": "Ahmed Rahman",
      "phoneNumber": "+880 1712345678",
      "relationship": "Self",
      "priority": "Critical Emergency",
      "ambulanceType": "ICU Ambulance",
      "pickupLocation": "Dhanmondi 32, Dhaka 1209, Bangladesh",
      "notes": "Patient experiencing chest pain and difficulty breathing",
      "bookingTime": DateTime.now(),
      "estimatedArrival": "8-12 minutes",
      "fare": "BDT 6,500",
    }
  ];

  @override
  void initState() {
    super.initState();
    _nameController.addListener(_validateForm);
    _phoneController.addListener(_validateForm);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _validateForm() {
    setState(() {});
  }

  bool get _isFormValid {
    return _nameController.text.trim().isNotEmpty &&
        _phoneController.text.trim().length >= 10 &&
        _selectedRelationship != null &&
        _selectedPriority != null &&
        _selectedAmbulanceType != null;
  }

  String _getPriorityString(MedicalPriority priority) {
    switch (priority) {
      case MedicalPriority.critical:
        return 'Critical Emergency';
      case MedicalPriority.urgent:
        return 'Urgent';
      case MedicalPriority.standard:
        return 'Standard';
    }
  }

  String _getAmbulanceTypeString(AmbulanceType type) {
    switch (type) {
      case AmbulanceType.basic:
        return 'Basic Life Support';
      case AmbulanceType.advanced:
        return 'Advanced Life Support';
      case AmbulanceType.icu:
        return 'ICU Ambulance';
    }
  }

  Future<void> _confirmBooking() async {
    if (!_formKey.currentState!.validate() || !_isFormValid) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // Create booking data
      final bookingData = {
        "id":
            "AMB${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}",
        "patientName": _nameController.text.trim(),
        "phoneNumber": "+880 ${_phoneController.text.trim()}",
        "relationship": _selectedRelationship,
        "priority": _getPriorityString(_selectedPriority!),
        "ambulanceType": _getAmbulanceTypeString(_selectedAmbulanceType!),
        "pickupLocation": _currentAddress,
        "notes": _notesController.text.trim(),
        "bookingTime": DateTime.now(),
        "estimatedArrival": _selectedPriority == MedicalPriority.critical
            ? "5-8 minutes"
            : _selectedPriority == MedicalPriority.urgent
                ? "8-12 minutes"
                : "15-20 minutes",
        "fare": _selectedAmbulanceType == AmbulanceType.icu
            ? "BDT 6,500"
            : _selectedAmbulanceType == AmbulanceType.advanced
                ? "BDT 3,500"
                : "BDT 2,000",
      };

      if (mounted) {
        HapticFeedback.heavyImpact();

        // Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                CustomIconWidget(
                  iconName: 'check_circle',
                  color: AppTheme.lightTheme.colorScheme.onPrimary,
                  size: 20,
                ),
                SizedBox(width: 3.w),
                Expanded(
                  child: Text(
                    'Ambulance booked successfully! Tracking ID: ${bookingData["id"]}',
                    style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                      color: AppTheme.lightTheme.colorScheme.onPrimary,
                    ),
                  ),
                ),
              ],
            ),
            backgroundColor: AppTheme.lightTheme.colorScheme.tertiary,
            duration: const Duration(seconds: 4),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        );

        // Navigate to tracking screen
        Navigator.pushReplacementNamed(context, '/ambulance-tracking');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                CustomIconWidget(
                  iconName: 'error',
                  color: AppTheme.lightTheme.colorScheme.onError,
                  size: 20,
                ),
                SizedBox(width: 3.w),
                const Expanded(
                  child: Text('Failed to book ambulance. Please try again.'),
                ),
              ],
            ),
            backgroundColor: AppTheme.lightTheme.colorScheme.error,
            duration: const Duration(seconds: 3),
            behavior: SnackBarBehavior.floating,
            action: SnackBarAction(
              label: 'Retry',
              textColor: AppTheme.lightTheme.colorScheme.onError,
              onPressed: _confirmBooking,
            ),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _callEmergencyHotline() {
    // In a real app, this would use url_launcher to make a phone call
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            CustomIconWidget(
              iconName: 'phone',
              color: AppTheme.lightTheme.colorScheme.error,
              size: 24,
            ),
            SizedBox(width: 3.w),
            const Text('Emergency Call'),
          ],
        ),
        content: const Text(
          'This will call the emergency hotline 999. Do you want to proceed?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // In real implementation: launch('tel:999');
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Calling emergency hotline 999...'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.lightTheme.colorScheme.error,
            ),
            child: const Text('Call Now'),
          ),
        ],
      ),
    );
  }

  void _editLocation() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: 50.h,
        decoration: BoxDecoration(
          color: AppTheme.lightTheme.colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            Container(
              width: 10.w,
              height: 0.5.h,
              margin: EdgeInsets.symmetric(vertical: 2.h),
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.colorScheme.outline,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Edit Pickup Location',
                    style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 3.h),
                  TextFormField(
                    initialValue: _currentAddress,
                    decoration: const InputDecoration(
                      labelText: 'Pickup Address',
                      hintText: 'Enter pickup location',
                    ),
                    maxLines: 2,
                    onChanged: (value) {
                      setState(() {
                        _currentAddress = value;
                      });
                    },
                  ),
                  SizedBox(height: 3.h),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: CustomIconWidget(
                            iconName: 'my_location',
                            color: AppTheme.lightTheme.colorScheme.primary,
                            size: 20,
                          ),
                          label: const Text('Use Current Location'),
                        ),
                      ),
                      SizedBox(width: 3.w),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: const Text('Update'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Book Ambulance',
          style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            HapticFeedback.lightImpact();
            Navigator.pop(context);
          },
          icon: CustomIconWidget(
            iconName: 'arrow_back_ios',
            color: AppTheme.lightTheme.colorScheme.onSurface,
            size: 24,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              HapticFeedback.lightImpact();
              Navigator.pop(context);
            },
            child: Text(
              'Cancel',
              style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                color: AppTheme.lightTheme.colorScheme.error,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Column(
          children: [
            Expanded(
              child: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  padding: EdgeInsets.only(bottom: 2.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Emergency Priority Banner
                      Container(
                        width: double.infinity,
                        margin: EdgeInsets.all(4.w),
                        padding: EdgeInsets.all(4.w),
                        decoration: BoxDecoration(
                          color: AppTheme.lightTheme.colorScheme.error
                              .withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppTheme.lightTheme.colorScheme.error
                                .withValues(alpha: 0.3),
                          ),
                        ),
                        child: Row(
                          children: [
                            CustomIconWidget(
                              iconName: 'emergency',
                              color: AppTheme.lightTheme.colorScheme.error,
                              size: 24,
                            ),
                            SizedBox(width: 3.w),
                            Expanded(
                              child: Text(
                                'Emergency medical services available 24/7. For life-threatening emergencies, call 999 immediately.',
                                style: AppTheme.lightTheme.textTheme.bodySmall
                                    ?.copyWith(
                                  color: AppTheme.lightTheme.colorScheme.error,
                                  fontWeight: FontWeight.w500,
                                  height: 1.4,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Pickup Location Card
                      PickupLocationCard(
                        address: _currentAddress,
                        onEditLocation: _editLocation,
                      ),

                      // Patient Information Card
                      PatientInformationCard(
                        nameController: _nameController,
                        phoneController: _phoneController,
                        selectedRelationship: _selectedRelationship,
                        onRelationshipChanged: (value) {
                          setState(() {
                            _selectedRelationship = value;
                          });
                        },
                      ),

                      // Medical Priority Selector
                      MedicalPrioritySelector(
                        selectedPriority: _selectedPriority,
                        onPriorityChanged: (priority) {
                          setState(() {
                            _selectedPriority = priority;
                          });
                        },
                      ),

                      // Additional Notes Card
                      AdditionalNotesCard(
                        notesController: _notesController,
                      ),

                      // Ambulance Type Selector
                      AmbulanceTypeSelector(
                        selectedType: _selectedAmbulanceType,
                        onTypeChanged: (type) {
                          setState(() {
                            _selectedAmbulanceType = type;
                          });
                        },
                      ),

                      SizedBox(height: 2.h),
                    ],
                  ),
                ),
              ),
            ),

            // Action Buttons
            BookingActionButtons(
              isFormValid: _isFormValid,
              isLoading: _isLoading,
              onConfirmBooking: _confirmBooking,
              onEmergencyCall: _callEmergencyHotline,
            ),
          ],
        ),
      ),
    );
  }
}
