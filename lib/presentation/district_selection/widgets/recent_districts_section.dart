import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import './district_list_item.dart';

class RecentDistrictsSection extends StatelessWidget {
  final List<Map<String, dynamic>> recentDistricts;
  final String? selectedDistrict;
  final Function(Map<String, dynamic>) onDistrictSelected;

  const RecentDistrictsSection({
    super.key,
    required this.recentDistricts,
    this.selectedDistrict,
    required this.onDistrictSelected,
  });

  @override
  Widget build(BuildContext context) {
    if (recentDistricts.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
          child: Row(
            children: [
              CustomIconWidget(
                iconName: 'history',
                color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                size: 18,
              ),
              SizedBox(width: 2.w),
              Text(
                'Recent Selections',
                style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 1.h),
        ...recentDistricts.map((district) => DistrictListItem(
              district: district,
              isSelected: selectedDistrict == district['name'],
              onTap: () => onDistrictSelected(district),
              searchQuery: '',
            )),
        SizedBox(height: 2.h),
        Container(
          height: 1,
          margin: EdgeInsets.symmetric(horizontal: 4.w),
          color: AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.2),
        ),
        SizedBox(height: 2.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          child: Text(
            'All Districts',
            style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
              color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        SizedBox(height: 1.h),
      ],
    );
  }
}
