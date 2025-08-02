import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class StatusCardWidget extends StatelessWidget {
  final Map<String, dynamic> ambulanceData;
  final Map<String, dynamic> driverData;

  const StatusCardWidget({
    super.key,
    required this.ambulanceData,
    required this.driverData,
  });

  @override
  Widget build(BuildContext context) {
    final status = ambulanceData["status"] as String? ?? "En Route";
    final timestamp = ambulanceData["lastUpdate"] as String? ?? "2 min ago";
    final estimatedTime =
        ambulanceData["estimatedArrival"] as String? ?? "5 min";

    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.2),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildStatusHeader(status, timestamp),
          SizedBox(height: 3.h),
          _buildDriverInfo(),
          SizedBox(height: 3.h),
          _buildEstimatedArrival(estimatedTime),
        ],
      ),
    );
  }

  Widget _buildStatusHeader(String status, String timestamp) {
    Color statusColor;
    IconData statusIcon;

    switch (status.toLowerCase()) {
      case 'dispatched':
        statusColor = AppTheme.lightTheme.colorScheme.tertiary;
        statusIcon = Icons.check_circle;
        break;
      case 'en route':
        statusColor = AppTheme.lightTheme.colorScheme.primary;
        statusIcon = Icons.directions_car;
        break;
      case 'arrived':
        statusColor = AppTheme.lightTheme.colorScheme.tertiary;
        statusIcon = Icons.location_on;
        break;
      default:
        statusColor = AppTheme.lightTheme.colorScheme.secondary;
        statusIcon = Icons.info;
    }

    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: statusColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: CustomIconWidget(
            iconName: statusIcon.codePoint.toString(),
            color: statusColor,
            size: 20,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                status,
                style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppTheme.lightTheme.colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                "Last updated $timestamp",
                style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.onSurface
                      .withValues(alpha: 0.7),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDriverInfo() {
    final driverName = driverData["name"] as String? ?? "Ahmed Rahman";
    final vehicleNumber = driverData["vehicleNumber"] as String? ?? "DHK-1234";
    final rating = driverData["rating"] as double? ?? 4.8;
    final driverPhoto = driverData["photo"] as String? ??
        "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&h=150&fit=crop&crop=face";

    return Container(
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.primary.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: AppTheme.lightTheme.colorScheme.primary.withValues(alpha: 0.1),
        ),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(25),
            child: CustomImageWidget(
              imageUrl: driverPhoto,
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  driverName,
                  style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppTheme.lightTheme.colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      "Vehicle: $vehicleNumber",
                      style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.onSurface
                            .withValues(alpha: 0.7),
                      ),
                    ),
                    const SizedBox(width: 8),
                    CustomIconWidget(
                      iconName: 'star',
                      color: Colors.amber,
                      size: 14,
                    ),
                    const SizedBox(width: 2),
                    Text(
                      rating.toString(),
                      style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.onSurface
                            .withValues(alpha: 0.7),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEstimatedArrival(String estimatedTime) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.error.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: AppTheme.lightTheme.colorScheme.error.withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        children: [
          Text(
            "Estimated Arrival",
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurface
                  .withValues(alpha: 0.7),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            estimatedTime,
            style: AppTheme.lightTheme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: AppTheme.lightTheme.colorScheme.error,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            "Please stay at your location",
            style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurface
                  .withValues(alpha: 0.6),
            ),
          ),
        ],
      ),
    );
  }
}
