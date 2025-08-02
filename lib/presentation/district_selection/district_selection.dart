import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/district_list_item.dart';
import './widgets/district_search_bar.dart';
import './widgets/empty_search_state.dart';
import './widgets/recent_districts_section.dart';

class DistrictSelection extends StatefulWidget {
  const DistrictSelection({super.key});

  @override
  State<DistrictSelection> createState() => _DistrictSelectionState();
}

class _DistrictSelectionState extends State<DistrictSelection> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String? _selectedDistrict;
  List<Map<String, dynamic>> _filteredDistricts = [];
  List<Map<String, dynamic>> _recentDistricts = [];

  // Complete list of Bangladesh districts
  final List<Map<String, dynamic>> _allDistricts = [
    {"id": 1, "name": "Bandarban", "division": "Chittagong"},
    {"id": 2, "name": "Barguna", "division": "Barisal"},
    {"id": 3, "name": "Barisal", "division": "Barisal"},
    {"id": 4, "name": "Bhola", "division": "Barisal"},
    {"id": 5, "name": "Bogra", "division": "Rajshahi"},
    {"id": 6, "name": "Brahmanbaria", "division": "Chittagong"},
    {"id": 7, "name": "Chandpur", "division": "Chittagong"},
    {"id": 8, "name": "Chittagong", "division": "Chittagong"},
    {"id": 9, "name": "Chuadanga", "division": "Khulna"},
    {"id": 10, "name": "Comilla", "division": "Chittagong"},
    {"id": 11, "name": "Cox's Bazar", "division": "Chittagong"},
    {"id": 12, "name": "Dhaka", "division": "Dhaka"},
    {"id": 13, "name": "Dinajpur", "division": "Rangpur"},
    {"id": 14, "name": "Faridpur", "division": "Dhaka"},
    {"id": 15, "name": "Feni", "division": "Chittagong"},
    {"id": 16, "name": "Gaibandha", "division": "Rangpur"},
    {"id": 17, "name": "Gazipur", "division": "Dhaka"},
    {"id": 18, "name": "Gopalganj", "division": "Dhaka"},
    {"id": 19, "name": "Habiganj", "division": "Sylhet"},
    {"id": 20, "name": "Jamalpur", "division": "Mymensingh"},
    {"id": 21, "name": "Jessore", "division": "Khulna"},
    {"id": 22, "name": "Jhalokati", "division": "Barisal"},
    {"id": 23, "name": "Jhenaidah", "division": "Khulna"},
    {"id": 24, "name": "Khagrachhari", "division": "Chittagong"},
    {"id": 25, "name": "Khulna", "division": "Khulna"},
    {"id": 26, "name": "Kishoreganj", "division": "Dhaka"},
    {"id": 27, "name": "Kurigram", "division": "Rangpur"},
    {"id": 28, "name": "Kushtia", "division": "Khulna"},
    {"id": 29, "name": "Lakshmipur", "division": "Chittagong"},
    {"id": 30, "name": "Lalmonirhat", "division": "Rangpur"},
    {"id": 31, "name": "Madaripur", "division": "Dhaka"},
    {"id": 32, "name": "Magura", "division": "Khulna"},
    {"id": 33, "name": "Manikganj", "division": "Dhaka"},
    {"id": 34, "name": "Meherpur", "division": "Khulna"},
    {"id": 35, "name": "Moulvibazar", "division": "Sylhet"},
    {"id": 36, "name": "Munshiganj", "division": "Dhaka"},
    {"id": 37, "name": "Mymensingh", "division": "Mymensingh"},
    {"id": 38, "name": "Naogaon", "division": "Rajshahi"},
    {"id": 39, "name": "Narail", "division": "Khulna"},
    {"id": 40, "name": "Narayanganj", "division": "Dhaka"},
    {"id": 41, "name": "Narsingdi", "division": "Dhaka"},
    {"id": 42, "name": "Natore", "division": "Rajshahi"},
    {"id": 43, "name": "Netrokona", "division": "Mymensingh"},
    {"id": 44, "name": "Nilphamari", "division": "Rangpur"},
    {"id": 45, "name": "Noakhali", "division": "Chittagong"},
    {"id": 46, "name": "Pabna", "division": "Rajshahi"},
    {"id": 47, "name": "Panchagarh", "division": "Rangpur"},
    {"id": 48, "name": "Patuakhali", "division": "Barisal"},
    {"id": 49, "name": "Pirojpur", "division": "Barisal"},
    {"id": 50, "name": "Rajbari", "division": "Dhaka"},
    {"id": 51, "name": "Rajshahi", "division": "Rajshahi"},
    {"id": 52, "name": "Rangamati", "division": "Chittagong"},
    {"id": 53, "name": "Rangpur", "division": "Rangpur"},
    {"id": 54, "name": "Satkhira", "division": "Khulna"},
    {"id": 55, "name": "Shariatpur", "division": "Dhaka"},
    {"id": 56, "name": "Sherpur", "division": "Mymensingh"},
    {"id": 57, "name": "Sirajganj", "division": "Rajshahi"},
    {"id": 58, "name": "Sunamganj", "division": "Sylhet"},
    {"id": 59, "name": "Sylhet", "division": "Sylhet"},
    {"id": 60, "name": "Tangail", "division": "Dhaka"},
    {"id": 61, "name": "Thakurgaon", "division": "Rangpur"},
  ];

  @override
  void initState() {
    super.initState();
    _initializeDistricts();
    _loadRecentDistricts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _initializeDistricts() {
    // Sort districts alphabetically
    _allDistricts
        .sort((a, b) => (a['name'] as String).compareTo(b['name'] as String));
    _filteredDistricts = List.from(_allDistricts);
  }

  void _loadRecentDistricts() {
    // Mock recent districts - in real app, load from SharedPreferences
    _recentDistricts = [
      {"id": 12, "name": "Dhaka", "division": "Dhaka"},
      {"id": 8, "name": "Chittagong", "division": "Chittagong"},
      {"id": 59, "name": "Sylhet", "division": "Sylhet"},
    ];
  }

  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query;
      if (query.isEmpty) {
        _filteredDistricts = List.from(_allDistricts);
      } else {
        _filteredDistricts = _allDistricts
            .where((district) => (district['name'] as String)
                .toLowerCase()
                .contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  void _clearSearch() {
    setState(() {
      _searchController.clear();
      _searchQuery = '';
      _filteredDistricts = List.from(_allDistricts);
    });
  }

  void _selectDistrict(Map<String, dynamic> district) {
    HapticFeedback.lightImpact();
    setState(() {
      _selectedDistrict = district['name'] as String;
    });

    // Add to recent districts if not already present
    final existingIndex = _recentDistricts.indexWhere(
      (recent) => recent['id'] == district['id'],
    );

    if (existingIndex == -1) {
      setState(() {
        _recentDistricts.insert(0, district);
        if (_recentDistricts.length > 5) {
          _recentDistricts.removeLast();
        }
      });
    } else {
      // Move to top if already exists
      setState(() {
        final existing = _recentDistricts.removeAt(existingIndex);
        _recentDistricts.insert(0, existing);
      });
    }

    // Navigate back with selected district
    Future.delayed(const Duration(milliseconds: 300), () {
      Navigator.pop(context, district);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildSearchBar(),
            Expanded(
              child: _buildDistrictsList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.scaffoldBackgroundColor,
        border: Border(
          bottom: BorderSide(
            color:
                AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.1),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () {
              HapticFeedback.lightImpact();
              Navigator.pop(context);
            },
            icon: CustomIconWidget(
              iconName: 'close',
              color: AppTheme.lightTheme.colorScheme.onSurface,
              size: 24,
            ),
            tooltip: 'Close',
          ),
          SizedBox(width: 2.w),
          Expanded(
            child: Text(
              'Districts',
              style: AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
                fontSize: 20.sp,
                fontWeight: FontWeight.w600,
                color: AppTheme.lightTheme.colorScheme.onSurface,
              ),
            ),
          ),
          if (_selectedDistrict != null)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.colorScheme.primary
                    .withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                'Selected',
                style: AppTheme.lightTheme.textTheme.labelSmall?.copyWith(
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.lightTheme.colorScheme.primary,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return DistrictSearchBar(
      controller: _searchController,
      onChanged: _onSearchChanged,
      onClear: _clearSearch,
    );
  }

  Widget _buildDistrictsList() {
    if (_searchQuery.isNotEmpty && _filteredDistricts.isEmpty) {
      return EmptySearchState(
        searchQuery: _searchQuery,
        onClearSearch: _clearSearch,
      );
    }

    return ListView(
      padding: EdgeInsets.only(bottom: 4.h),
      children: [
        if (_searchQuery.isEmpty)
          RecentDistrictsSection(
            recentDistricts: _recentDistricts,
            selectedDistrict: _selectedDistrict,
            onDistrictSelected: _selectDistrict,
          ),
        ..._filteredDistricts.map((district) => DistrictListItem(
              district: district,
              isSelected: _selectedDistrict == district['name'],
              onTap: () => _selectDistrict(district),
              searchQuery: _searchQuery,
            )),
        if (_filteredDistricts.isNotEmpty)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
            child: Text(
              '${_filteredDistricts.length} district${_filteredDistricts.length == 1 ? '' : 's'} found',
              textAlign: TextAlign.center,
              style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                fontSize: 11.sp,
                color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
      ],
    );
  }
}
