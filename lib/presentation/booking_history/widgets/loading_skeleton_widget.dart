import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class LoadingSkeletonWidget extends StatefulWidget {
  const LoadingSkeletonWidget({super.key});

  @override
  State<LoadingSkeletonWidget> createState() => _LoadingSkeletonWidgetState();
}

class _LoadingSkeletonWidgetState extends State<LoadingSkeletonWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _animation = Tween<double>(
      begin: 0.3,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _animationController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return ListView.builder(
          padding: EdgeInsets.symmetric(vertical: 2.h),
          itemCount: 5,
          itemBuilder: (context, index) => _buildSkeletonCard(theme),
        );
      },
    );
  }

  Widget _buildSkeletonCard(ThemeData theme) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.shadow.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSkeletonHeader(theme),
          SizedBox(height: 1.5.h),
          _buildSkeletonLocation(theme),
          SizedBox(height: 1.5.h),
          _buildSkeletonService(theme),
          SizedBox(height: 1.5.h),
          _buildSkeletonFooter(theme),
        ],
      ),
    );
  }

  Widget _buildSkeletonHeader(ThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildShimmerBox(
                width: 40.w,
                height: 2.h,
                theme: theme,
              ),
              SizedBox(height: 0.5.h),
              _buildShimmerBox(
                width: 25.w,
                height: 1.5.h,
                theme: theme,
              ),
            ],
          ),
        ),
        _buildShimmerBox(
          width: 20.w,
          height: 3.h,
          theme: theme,
          borderRadius: 16,
        ),
      ],
    );
  }

  Widget _buildSkeletonLocation(ThemeData theme) {
    return Row(
      children: [
        _buildShimmerBox(
          width: 5.w,
          height: 5.w,
          theme: theme,
          borderRadius: 2.5.w,
        ),
        SizedBox(width: 3.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildShimmerBox(
                width: 25.w,
                height: 1.5.h,
                theme: theme,
              ),
              SizedBox(height: 0.5.h),
              _buildShimmerBox(
                width: 60.w,
                height: 1.8.h,
                theme: theme,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSkeletonService(ThemeData theme) {
    return Row(
      children: [
        Expanded(
          child: Row(
            children: [
              _buildShimmerBox(
                width: 5.w,
                height: 5.w,
                theme: theme,
                borderRadius: 2.5.w,
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildShimmerBox(
                      width: 30.w,
                      height: 1.5.h,
                      theme: theme,
                    ),
                    SizedBox(height: 0.5.h),
                    _buildShimmerBox(
                      width: 35.w,
                      height: 1.8.h,
                      theme: theme,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 4.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            _buildShimmerBox(
              width: 15.w,
              height: 1.5.h,
              theme: theme,
            ),
            SizedBox(height: 0.5.h),
            _buildShimmerBox(
              width: 18.w,
              height: 1.8.h,
              theme: theme,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSkeletonFooter(ThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildShimmerBox(
          width: 30.w,
          height: 2.2.h,
          theme: theme,
        ),
        _buildShimmerBox(
          width: 6.w,
          height: 6.w,
          theme: theme,
          borderRadius: 3.w,
        ),
      ],
    );
  }

  Widget _buildShimmerBox({
    required double width,
    required double height,
    required ThemeData theme,
    double? borderRadius,
  }) {
    return Opacity(
      opacity: _animation.value,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: theme.colorScheme.onSurface.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(borderRadius ?? 4),
        ),
      ),
    );
  }
}
