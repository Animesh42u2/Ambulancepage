import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class ProgressIndicatorWidget extends StatelessWidget {
  final String currentStatus;

  const ProgressIndicatorWidget({
    super.key,
    required this.currentStatus,
  });

  @override
  Widget build(BuildContext context) {
    final stages = [
      {"label": "Confirmed", "status": "confirmed"},
      {"label": "Dispatched", "status": "dispatched"},
      {"label": "En Route", "status": "en route"},
      {"label": "Arrived", "status": "arrived"},
    ];

    final currentIndex = stages.indexWhere(
      (stage) =>
          (stage["status"] as String).toLowerCase() ==
          currentStatus.toLowerCase(),
    );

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
          Text(
            "Booking Progress",
            style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: AppTheme.lightTheme.colorScheme.onSurface,
            ),
          ),
          SizedBox(height: 3.h),
          _buildProgressSteps(stages, currentIndex),
        ],
      ),
    );
  }

  Widget _buildProgressSteps(
      List<Map<String, String>> stages, int currentIndex) {
    return Row(
      children: List.generate(stages.length, (index) {
        final isCompleted = index <= currentIndex;
        final isActive = index == currentIndex;
        final isLast = index == stages.length - 1;

        return Expanded(
          child: Row(
            children: [
              Expanded(
                child: Column(
                  children: [
                    _buildStepCircle(isCompleted, isActive, index + 1),
                    const SizedBox(height: 8),
                    Text(
                      stages[index]["label"]!,
                      style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                        color: isCompleted
                            ? AppTheme.lightTheme.colorScheme.primary
                            : AppTheme.lightTheme.colorScheme.onSurface
                                .withValues(alpha: 0.6),
                        fontWeight:
                            isActive ? FontWeight.w600 : FontWeight.w400,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              if (!isLast) _buildConnectorLine(index < currentIndex),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildStepCircle(bool isCompleted, bool isActive, int stepNumber) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: isCompleted
            ? AppTheme.lightTheme.colorScheme.primary
            : AppTheme.lightTheme.colorScheme.surface,
        shape: BoxShape.circle,
        border: Border.all(
          color: isCompleted
              ? AppTheme.lightTheme.colorScheme.primary
              : AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.3),
          width: 2,
        ),
        boxShadow: isActive
            ? [
                BoxShadow(
                  color: AppTheme.lightTheme.colorScheme.primary
                      .withValues(alpha: 0.3),
                  blurRadius: 8,
                  spreadRadius: 2,
                ),
              ]
            : null,
      ),
      child: isCompleted
          ? CustomIconWidget(
              iconName: 'check',
              color: Colors.white,
              size: 18,
            )
          : Center(
              child: Text(
                stepNumber.toString(),
                style: AppTheme.lightTheme.textTheme.labelMedium?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.onSurface
                      .withValues(alpha: 0.6),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
    );
  }

  Widget _buildConnectorLine(bool isCompleted) {
    return Container(
      width: 20,
      height: 2,
      margin: const EdgeInsets.only(bottom: 40),
      decoration: BoxDecoration(
        color: isCompleted
            ? AppTheme.lightTheme.colorScheme.primary
            : AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(1),
      ),
    );
  }
}
