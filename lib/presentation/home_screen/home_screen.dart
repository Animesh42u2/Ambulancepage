import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_bottom_bar.dart';
import './widgets/address_input_widget.dart';
import './widgets/area_validation_widget.dart';
import './widgets/book_ambulance_button_widget.dart';
import './widgets/district_dropdown_widget.dart';
import './widgets/emergency_header_widget.dart';
import './widgets/language_toggle_widget.dart';
import './widgets/location_card_widget.dart';
import './widgets/quick_action_card_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _addressController = TextEditingController();

  // State variables
  bool _isUsingCurrentLocation = true;
  bool _isLoadingLocation = false;
  bool _isEnglish = true;
  bool _showAreaError = false;
  bool _isBookingLoading = false;
  String _currentAddress = '';
  String? _selectedDistrict;
  List<String> _addressSuggestions = [];

  // Bangladesh districts list
  // final List<String> _bangladeshDistricts = [
  //   'Bandarban',
  //   'Barguna',
  //   'Barisal',
  //   'Bhola',
  //   'Bogra',
  //   'Brahmanbaria',
  //   'Chandpur',
  //   'Chittagong',
  //   'Chuadanga',
  //   'Comilla',
  //   'Cox\'s Bazar',
  //   'Dhaka',
  //   'Dinajpur',
  //   'Faridpur',
  //   'Feni',
  //   'Gaibandha',
  //   'Gazipur',
  //   'Gopalganj',
  //   'Habiganj',
  //   'Jamalpur',
  //   'Jessore',
  //   'Jhalokati',
  //   'Jhenaidah',
  //   'Khagrachhari',
  //   'Khulna',
  //   'Kishoreganj',
  //   'Kurigram',
  //   'Kushtia',
  //   'Lakshmipur',
  //   'Lalmonirhat',
  //   'Madaripur',
  //   'Magura',
  //   'Manikganj',
  //   'Meherpur',
  //   'Moulvibazar',
  //   'Munshiganj',
  //   'Mymensingh',
  //   'Naogaon',
  //   'Narail',
  //   'Narayanganj',
  //   'Narsingdi',
  //   'Natore',
  //   'Netrokona',
  //   'Nilphamari',
  //   'Noakhali',
  //   'Pabna',
  //   'Panchagarh',
  //   'Patuakhali',
  //   'Pirojpur',
  //   'Rajbari',
  //   'Rajshahi',
  //   'Rangamati',
  //   'Rangpur',
  //   'Satkhira',
  //   'Shariatpur',
  //   'Sherpur',
  //   'Sirajganj',
  //   'Sunamganj',
  //   'Sylhet',
  //   'Tangail',
  //   'Thakurgaon'
  // ];

  // Mock address suggestions for Bangladesh
  final List<String> _mockAddressSuggestions = [
    'Dhanmondi, Dhaka',
    'Gulshan, Dhaka',
    'Banani, Dhaka',
    'Uttara, Dhaka',
    'Mirpur, Dhaka',
    'Wari, Dhaka',
    'Old Dhaka',
    'Chittagong Port Area',
    'Sylhet City Center',
    'Khulna Shipyard Area',
    'Rajshahi University Area',
    'Barisal Sadar',
    'Rangpur Medical College',
    'Comilla Cantonment',
    'Jessore Sadar Hospital',
  ];

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  @override
  void dispose() {
    _addressController.dispose();
    super.dispose();
  }

  Future<void> _getCurrentLocation() async {
    if (!_isUsingCurrentLocation) return;

    setState(() {
      _isLoadingLocation = true;
    });

    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        setState(() {
          _currentAddress = 'Location services are disabled';
          _isLoadingLocation = false;
        });
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          setState(() {
            _currentAddress = 'Location permission denied';
            _isLoadingLocation = false;
          });
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        setState(() {
          _currentAddress = 'Location permission permanently denied';
          _isLoadingLocation = false;
        });
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 10),
      );

      // Mock reverse geocoding for demonstration
      String mockAddress =
          _getMockAddressFromCoordinates(position.latitude, position.longitude);

      setState(() {
        _currentAddress = mockAddress;
        _isLoadingLocation = false;
      });
    } catch (e) {
      setState(() {
        _currentAddress = 'Unable to get current location';
        _isLoadingLocation = false;
      });
    }
  }

  String _getMockAddressFromCoordinates(double lat, double lng) {
    // Mock address based on coordinates (simplified for demo)
    if (lat >= 23.7 && lat <= 23.9 && lng >= 90.3 && lng <= 90.5) {
      return 'Dhanmondi 27, Dhaka 1209, Bangladesh';
    } else if (lat >= 22.3 && lat <= 22.4 && lng >= 91.7 && lng <= 91.9) {
      return 'Agrabad, Chittagong 4100, Bangladesh';
    } else {
      return 'Dhaka Division, Bangladesh';
    }
  }

  void _onAddressChanged(String value) {
    if (value.isEmpty) {
      setState(() {
        _addressSuggestions = [];
      });
      return;
    }

    List<String> suggestions = _mockAddressSuggestions
        .where((address) => address.toLowerCase().contains(value.toLowerCase()))
        .toList();

    setState(() {
      _addressSuggestions = suggestions;
    });
  }

  void _onSuggestionTap(String suggestion) {
    _addressController.text = suggestion;
    setState(() {
      _addressSuggestions = [];
      _showAreaError = false;
    });
  }

  void _onToggleLocation() {
    setState(() {
      _isUsingCurrentLocation = !_isUsingCurrentLocation;
      _showAreaError = false;
    });

    if (_isUsingCurrentLocation) {
      _addressController.clear();
      _addressSuggestions.clear();
      _getCurrentLocation();
    } else {
      setState(() {
        _currentAddress = '';
      });
    }
  }

  void _onDistrictTap() {
    Navigator.pushNamed(context, '/district-selection');
  }

  void _onLanguageToggle() {
    setState(() {
      _isEnglish = !_isEnglish;
    });
    HapticFeedback.lightImpact();
  }

  void _onBookAmbulance() {
    // Validate location selection
    bool hasValidLocation = _isUsingCurrentLocation
        ? _currentAddress.isNotEmpty &&
            _currentAddress != 'Location not detected'
        : _addressController.text.isNotEmpty;

    if (!hasValidLocation || _selectedDistrict == null) {
      setState(() {
        _showAreaError = true;
      });
      HapticFeedback.heavyImpact();
      return;
    }

    setState(() {
      _isBookingLoading = true;
      _showAreaError = false;
    });

    // Simulate booking process
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _isBookingLoading = false;
        });
        Navigator.pushNamed(context, '/ambulance-booking');
      }
    });
  }

  void _onQuickActionTap(String action) {
    switch (action) {
      case 'recent':
        Navigator.pushNamed(context, '/booking-history');
        break;
      case 'contacts':
        // Navigate to emergency contacts
        break;
      case 'hospitals':
        // Navigate to nearby hospitals
        break;
    }
  }

  void _onBottomNavTap(int index) {
    switch (index) {
      case 0:
        // Already on home
        break;
      case 1:
        Navigator.pushNamed(context, '/district-selection');
        break;
      case 2:
        Navigator.pushNamed(context, '/ambulance-booking');
        break;
      case 3:
        Navigator.pushNamed(context, '/booking-history');
        break;
    }
  }

  Future<void> _onRefresh() async {
    HapticFeedback.lightImpact();
    if (_isUsingCurrentLocation) {
      await _getCurrentLocation();
    }
  }

  @override
  Widget build(BuildContext context) {
    bool canBookAmbulance = (_isUsingCurrentLocation
            ? _currentAddress.isNotEmpty &&
                _currentAddress != 'Location not detected' &&
                !_currentAddress.contains('Unable') &&
                !_currentAddress.contains('denied')
            : _addressController.text.isNotEmpty) &&
        _selectedDistrict != null;

    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      appBar: CustomAppBar.home(
        title: _isEnglish ? 'Ambulance Finder' : 'অ্যাম্বুলেন্স খুঁজুন',
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 4.w),
            child: LanguageToggleWidget(
              isEnglish: _isEnglish,
              onToggle: _onLanguageToggle,
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _onRefresh,
        color: AppTheme.lightTheme.colorScheme.primary,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 2.h),

                // Emergency Header
                const EmergencyHeaderWidget(),

                SizedBox(height: 3.h),

                // Location Card
                LocationCardWidget(
                  currentAddress: _currentAddress,
                  isUsingCurrentLocation: _isUsingCurrentLocation,
                  onToggleLocation: _onToggleLocation,
                  isLoadingLocation: _isLoadingLocation,
                ),

                SizedBox(height: 3.h),

                // Manual Address Input
                AddressInputWidget(
                  controller: _addressController,
                  onChanged: _onAddressChanged,
                  suggestions: _addressSuggestions,
                  onSuggestionTap: _onSuggestionTap,
                  isEnabled: !_isUsingCurrentLocation,
                ),

                SizedBox(height: 3.h),

                // District Dropdown
                DistrictDropdownWidget(
                  selectedDistrict: _selectedDistrict,
                  onTap: _onDistrictTap,
                  hasError: _showAreaError && _selectedDistrict == null,
                ),

                SizedBox(height: 2.h),

                // Area Validation Error
                AreaValidationWidget(
                  showError: _showAreaError,
                ),

                SizedBox(height: 4.h),

                // Book Ambulance Button
                BookAmbulanceButtonWidget(
                  isEnabled: canBookAmbulance,
                  onPressed: _onBookAmbulance,
                  isLoading: _isBookingLoading,
                ),

                SizedBox(height: 4.h),

                // Quick Actions Section
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                  child: Text(
                    _isEnglish ? 'Quick Actions' : 'দ্রুত কার্যক্রম',
                    style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                SizedBox(height: 2.h),

                // Quick Action Cards
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                  child: Column(
                    children: [
                      QuickActionCardWidget(
                        title:
                            _isEnglish ? 'Recent Bookings' : 'সাম্প্রতিক বুকিং',
                        subtitle: _isEnglish
                            ? 'View your booking history'
                            : 'আপনার বুকিং ইতিহাস দেখুন',
                        iconName: 'history',
                        onTap: () => _onQuickActionTap('recent'),
                      ),
                      SizedBox(height: 2.h),
                      QuickActionCardWidget(
                        title:
                            _isEnglish ? 'Emergency Contacts' : 'জরুরি যোগাযোগ',
                        subtitle: _isEnglish
                            ? 'Manage emergency contacts'
                            : 'জরুরি যোগাযোগ পরিচালনা করুন',
                        iconName: 'contact_phone',
                        onTap: () => _onQuickActionTap('contacts'),
                        iconColor: AppTheme.lightTheme.colorScheme.error,
                      ),
                      SizedBox(height: 2.h),
                      QuickActionCardWidget(
                        title: _isEnglish
                            ? 'Nearby Hospitals'
                            : 'কাছাকাছি হাসপাতাল',
                        subtitle: _isEnglish
                            ? 'Find hospitals near you'
                            : 'আপনার কাছাকাছি হাসপাতাল খুঁজুন',
                        iconName: 'local_hospital',
                        onTap: () => _onQuickActionTap('hospitals'),
                        iconColor: AppTheme.lightTheme.colorScheme.tertiary,
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 4.h),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomBar.home(
        onTap: _onBottomNavTap,
        hasActiveBooking: false,
        activeBookingCount: 0,
      ),
    );
  }
}
