import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_bottom_bar.dart';
import './widgets/booking_card_widget.dart';
import './widgets/empty_state_widget.dart';
import './widgets/filter_bottom_sheet_widget.dart';
import './widgets/loading_skeleton_widget.dart';
import './widgets/search_filter_bar_widget.dart';

class BookingHistory extends StatefulWidget {
  const BookingHistory({super.key});

  @override
  State<BookingHistory> createState() => _BookingHistoryState();
}

class _BookingHistoryState extends State<BookingHistory>
    with TickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  String _searchQuery = '';
  Map<String, dynamic> _activeFilters = {};
  bool _isLoading = false;
  bool _isLoadingMore = false;
  bool _hasMoreData = true;
  // int _currentPage = 1;

  List<Map<String, dynamic>> _allBookings = [];
  List<Map<String, dynamic>> _filteredBookings = [];

  // Mock booking data
  final List<Map<String, dynamic>> _mockBookings = [
    {
      "id": 1,
      "bookingId": "AMB001234",
      "bookingDate": DateTime.now().subtract(const Duration(hours: 2)),
      "pickupLocation": "Dhaka Medical College Hospital, Ramna, Dhaka",
      "destinationLocation": "Square Hospital, Panthapath, Dhaka",
      "ambulanceType": "Advanced Life Support",
      "status": "In Progress",
      "totalCost": "৳ 1,200",
      "duration": "45 min",
      "driverName": "Mohammad Rahman",
      "driverPhone": "+880 1712-345678",
      "vehicleNumber": "DHK-GA-1234",
      "rating": null,
    },
    {
      "id": 2,
      "bookingId": "AMB001233",
      "bookingDate": DateTime.now().subtract(const Duration(days: 1)),
      "pickupLocation": "Bashundhara Residential Area, Block A, Dhaka",
      "destinationLocation": "United Hospital, Gulshan, Dhaka",
      "ambulanceType": "Basic Life Support",
      "status": "Completed",
      "totalCost": "৳ 800",
      "duration": "30 min",
      "driverName": "Abdul Karim",
      "driverPhone": "+880 1798-765432",
      "vehicleNumber": "DHK-GA-5678",
      "rating": 4.8,
    },
    {
      "id": 3,
      "bookingId": "AMB001232",
      "bookingDate": DateTime.now().subtract(const Duration(days: 3)),
      "pickupLocation": "Uttara Sector 7, House 45, Road 12, Dhaka",
      "destinationLocation": "Apollo Hospital, Bashundhara, Dhaka",
      "ambulanceType": "Critical Care",
      "status": "Completed",
      "totalCost": "৳ 1,500",
      "duration": "1 hr 15 min",
      "driverName": "Rafiqul Islam",
      "driverPhone": "+880 1634-987654",
      "vehicleNumber": "DHK-GA-9012",
      "rating": 5.0,
    },
    {
      "id": 4,
      "bookingId": "AMB001231",
      "bookingDate": DateTime.now().subtract(const Duration(days: 5)),
      "pickupLocation": "Mirpur DOHS, Road 9, House 123, Dhaka",
      "destinationLocation": "Labaid Hospital, Dhanmondi, Dhaka",
      "ambulanceType": "Emergency Response",
      "status": "Cancelled",
      "totalCost": "৳ 0",
      "duration": null,
      "driverName": null,
      "driverPhone": null,
      "vehicleNumber": null,
      "rating": null,
    },
    {
      "id": 5,
      "bookingId": "AMB001230",
      "bookingDate": DateTime.now().subtract(const Duration(days: 7)),
      "pickupLocation": "Wari, Old Dhaka, House 67, Lane 3",
      "destinationLocation": "Dhaka Medical College Hospital, Ramna",
      "ambulanceType": "Patient Transport",
      "status": "Completed",
      "totalCost": "৳ 600",
      "duration": "25 min",
      "driverName": "Shahidul Alam",
      "driverPhone": "+880 1555-123456",
      "vehicleNumber": "DHK-GA-3456",
      "rating": 4.5,
    },
    {
      "id": 6,
      "bookingId": "AMB001229",
      "bookingDate": DateTime.now().subtract(const Duration(days: 10)),
      "pickupLocation": "Banani, Road 11, House 25, Dhaka",
      "destinationLocation": "Ibn Sina Hospital, Dhanmondi, Dhaka",
      "ambulanceType": "Basic Life Support",
      "status": "Completed",
      "totalCost": "৳ 750",
      "duration": "35 min",
      "driverName": "Nasir Ahmed",
      "driverPhone": "+880 1777-654321",
      "vehicleNumber": "DHK-GA-7890",
      "rating": 4.2,
    },
  ];

  @override
  void initState() {
    super.initState();
    _initializeData();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _initializeData() {
    setState(() {
      _isLoading = true;
    });

    // Simulate API call delay
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        setState(() {
          _allBookings = List.from(_mockBookings);
          _filteredBookings = List.from(_allBookings);
          _isLoading = false;
        });
      }
    });
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      _loadMoreBookings();
    }
  }

  void _loadMoreBookings() {
    if (_isLoadingMore || !_hasMoreData) return;

    setState(() {
      _isLoadingMore = true;
    });

    // Simulate loading more data
    Future.delayed(const Duration(milliseconds: 1000), () {
      if (mounted) {
        setState(() {
          _isLoadingMore = false;
          _hasMoreData = false; // No more data for demo
        });
      }
    });
  }

  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query;
    });
    _applyFilters();
  }

  void _onFiltersApplied(Map<String, dynamic> filters) {
    setState(() {
      _activeFilters = filters;
    });
    _applyFilters();
  }

  void _applyFilters() {
    List<Map<String, dynamic>> filtered = List.from(_allBookings);

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((booking) {
        final searchLower = _searchQuery.toLowerCase();
        return (booking['pickupLocation'] as String)
                .toLowerCase()
                .contains(searchLower) ||
            (booking['ambulanceType'] as String)
                .toLowerCase()
                .contains(searchLower) ||
            (booking['bookingId'] as String)
                .toLowerCase()
                .contains(searchLower);
      }).toList();
    }

    // Apply status filter
    if (_activeFilters['status'] != null) {
      filtered = filtered
          .where((booking) => booking['status'] == _activeFilters['status'])
          .toList();
    }

    // Apply date range filter
    if (_activeFilters['startDate'] != null &&
        _activeFilters['endDate'] != null) {
      final startDate = _activeFilters['startDate'] as DateTime;
      final endDate = _activeFilters['endDate'] as DateTime;

      filtered = filtered.where((booking) {
        final bookingDate = booking['bookingDate'] as DateTime;
        return bookingDate
                .isAfter(startDate.subtract(const Duration(days: 1))) &&
            bookingDate.isBefore(endDate.add(const Duration(days: 1)));
      }).toList();
    }

    // Apply ambulance type filter
    if (_activeFilters['ambulanceTypes'] != null) {
      final types = _activeFilters['ambulanceTypes'] as List<String>;
      filtered = filtered
          .where((booking) => types.contains(booking['ambulanceType']))
          .toList();
    }

    setState(() {
      _filteredBookings = filtered;
    });
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        maxChildSize: 0.9,
        minChildSize: 0.5,
        builder: (context, scrollController) => FilterBottomSheetWidget(
          currentFilters: _activeFilters,
          onFiltersApplied: _onFiltersApplied,
        ),
      ),
    );
  }

  void _onBookingTap(Map<String, dynamic> booking) {
    HapticFeedback.lightImpact();
    // Navigate to booking details
    // Navigator.pushNamed(context, '/booking-details', arguments: booking);
  }

  void _onBookAgain(Map<String, dynamic> booking) {
    HapticFeedback.lightImpact();
    // Navigate to booking screen with pre-filled location
    Navigator.pushNamed(context, '/ambulance-booking', arguments: {
      'pickupLocation': booking['pickupLocation'],
    });
  }

  void _onShareReceipt(Map<String, dynamic> booking) {
    HapticFeedback.lightImpact();
    // Implement share functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Receipt shared for booking #${booking['bookingId']}'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _onRateService(Map<String, dynamic> booking) {
    HapticFeedback.lightImpact();
    // Show rating dialog
    _showRatingDialog(booking);
  }

  void _showRatingDialog(Map<String, dynamic> booking) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Rate Your Experience'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
                'How was your experience with booking #${booking['bookingId']}?'),
            SizedBox(height: 2.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                return IconButton(
                  onPressed: () {
                    // Handle rating
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content:
                            Text('Thank you for rating ${index + 1} stars!'),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                  icon: CustomIconWidget(
                    iconName: 'star',
                    color: AppTheme.lightTheme.colorScheme.tertiary,
                    size: 32,
                  ),
                );
              }),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
        ],
      ),
    );
  }

  void _onBookNow() {
    HapticFeedback.lightImpact();
    Navigator.pushNamed(context, '/home-screen');
  }

  Future<void> _onRefresh() async {
    HapticFeedback.lightImpact();
    _initializeData();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasActiveFilters =
        _activeFilters.values.any((value) => value != null);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Booking History',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        backgroundColor: theme.appBarTheme.backgroundColor,
        foregroundColor: theme.appBarTheme.foregroundColor,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        actions: [
          IconButton(
            onPressed: () {
              HapticFeedback.lightImpact();
              // Navigate to search screen or show search
            },
            icon: CustomIconWidget(
              iconName: 'search',
              color: theme.appBarTheme.foregroundColor ??
                  theme.colorScheme.onSurface,
              size: 24,
            ),
            tooltip: 'Search',
          ),
          IconButton(
            onPressed: _showFilterBottomSheet,
            icon: Stack(
              children: [
                CustomIconWidget(
                  iconName: 'tune',
                  color: theme.appBarTheme.foregroundColor ??
                      theme.colorScheme.onSurface,
                  size: 24,
                ),
                if (hasActiveFilters)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.error,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
              ],
            ),
            tooltip: 'Filter',
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            SearchFilterBarWidget(
              searchQuery: _searchQuery,
              onSearchChanged: _onSearchChanged,
              onFilterTap: _showFilterBottomSheet,
              hasActiveFilters: hasActiveFilters,
            ),
            Expanded(
              child: _buildBody(),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomBar.history(
        onTap: (index) {
          // Handle bottom navigation
          switch (index) {
            case 0:
              Navigator.pushNamedAndRemoveUntil(
                  context, '/home-screen', (route) => false);
              break;
            case 1:
              Navigator.pushNamedAndRemoveUntil(
                  context, '/district-selection', (route) => false);
              break;
            case 2:
              Navigator.pushNamedAndRemoveUntil(
                  context, '/ambulance-booking', (route) => false);
              break;
            case 3:
              // Already on history screen
              break;
          }
        },
        hasActiveBooking:
            _allBookings.any((booking) => booking['status'] == 'In Progress'),
        activeBookingCount: _allBookings
            .where((booking) => booking['status'] == 'In Progress')
            .length,
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const LoadingSkeletonWidget();
    }

    if (_filteredBookings.isEmpty) {
      return _searchQuery.isNotEmpty || _activeFilters.isNotEmpty
          ? _buildNoResultsFound()
          : EmptyStateWidget(onBookNow: _onBookNow);
    }

    return RefreshIndicator(
      onRefresh: _onRefresh,
      color: AppTheme.lightTheme.colorScheme.primary,
      child: ListView.builder(
        controller: _scrollController,
        padding: EdgeInsets.only(bottom: 2.h),
        itemCount: _filteredBookings.length + (_isLoadingMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == _filteredBookings.length) {
            return _buildLoadingMoreIndicator();
          }

          final booking = _filteredBookings[index];
          return BookingCardWidget(
            booking: booking,
            onTap: () => _onBookingTap(booking),
            onBookAgain: () => _onBookAgain(booking),
            onShareReceipt: () => _onShareReceipt(booking),
            onRateService: () => _onRateService(booking),
          );
        },
      ),
    );
  }

  Widget _buildNoResultsFound() {
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 8.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomIconWidget(
              iconName: 'search_off',
              color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
              size: 64,
            ),
            SizedBox(height: 3.h),
            Text(
              'No Results Found',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: theme.colorScheme.onSurface,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 2.h),
            Text(
              'Try adjusting your search or filters to find what you\'re looking for.',
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 4.h),
            OutlinedButton(
              onPressed: () {
                HapticFeedback.lightImpact();
                setState(() {
                  _searchQuery = '';
                  _activeFilters.clear();
                  _searchController.clear();
                });
                _applyFilters();
              },
              child: Text('Clear Filters'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingMoreIndicator() {
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.all(4.w),
      child: Center(
        child: SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            valueColor: AlwaysStoppedAnimation<Color>(
              theme.colorScheme.primary,
            ),
          ),
        ),
      ),
    );
  }
}
