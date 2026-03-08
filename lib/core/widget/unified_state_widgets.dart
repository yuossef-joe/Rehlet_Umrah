import 'package:flutter/material.dart';
import 'package:rehlet_umrah/core/resources/color_manager.dart';
import 'package:rehlet_umrah/core/resources/font_manager.dart';
import 'package:rehlet_umrah/core/resources/style_manager.dart';
import 'package:rehlet_umrah/core/resources/values_manager.dart';

/// Unified shimmer widget for consistent loading states across the app
class UnifiedShimmer extends StatefulWidget {
  const UnifiedShimmer({
    super.key,
    this.type = ShimmerType.horizontal,
    this.itemCount = 5,
    this.height = 120,
    this.itemWidth = 100,
    this.itemHeight = 100,
    this.padding = const EdgeInsets.symmetric(horizontal: AppPadding.p16),
    this.spacing = 12,
  });

  final ShimmerType type;
  final int itemCount;
  final double height;
  final double itemWidth;
  final double itemHeight;
  final EdgeInsets padding;
  final double spacing;

  @override
  State<UnifiedShimmer> createState() => _UnifiedShimmerState();
}

class _UnifiedShimmerState extends State<UnifiedShimmer>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();
    _animation = Tween<double>(
      begin: 0.3,
      end: 0.7,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return switch (widget.type) {
          ShimmerType.horizontal => _buildHorizontalShimmer(),
          ShimmerType.grid => _buildGridShimmer(),
          ShimmerType.vertical => _buildVerticalShimmer(),
          ShimmerType.card => _buildCardShimmer(),
        };
      },
    );
  }

  Widget _buildShimmerBox({
    required double width,
    required double height,
    double borderRadius = 12,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey.shade300.withOpacity(_animation.value),
        borderRadius: BorderRadius.circular(borderRadius),
      ),
    );
  }

  Widget _buildHorizontalShimmer() {
    return SizedBox(
      height: widget.height,
      child: ListView.separated(
        padding: widget.padding,
        scrollDirection: Axis.horizontal,
        itemCount: widget.itemCount,
        separatorBuilder: (_, __) => SizedBox(width: widget.spacing),
        itemBuilder: (_, __) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildShimmerBox(
              width: widget.itemWidth,
              height: widget.itemHeight,
              borderRadius: 16,
            ),
            const SizedBox(height: 8),
            _buildShimmerBox(width: 60, height: 12, borderRadius: 4),
          ],
        ),
      ),
    );
  }

  Widget _buildGridShimmer() {
    return GridView.builder(
      padding: widget.padding,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 5,
        crossAxisSpacing: widget.spacing,
        mainAxisSpacing: widget.spacing,
        childAspectRatio: 0.8,
      ),
      itemCount: widget.itemCount,
      itemBuilder: (_, __) => Column(
        children: [
          _buildShimmerBox(
            width: widget.itemWidth,
            height: widget.itemHeight,
            borderRadius: 16,
          ),
          const SizedBox(height: 8),
          _buildShimmerBox(width: 50, height: 10, borderRadius: 4),
        ],
      ),
    );
  }

  Widget _buildVerticalShimmer() {
    return ListView.separated(
      padding: widget.padding,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: widget.itemCount,
      separatorBuilder: (_, __) => SizedBox(height: widget.spacing),
      itemBuilder: (_, __) => Row(
        children: [
          _buildShimmerBox(width: 80, height: 80, borderRadius: 12),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildShimmerBox(
                  width: double.infinity,
                  height: 16,
                  borderRadius: 4,
                ),
                const SizedBox(height: 8),
                _buildShimmerBox(width: 150, height: 12, borderRadius: 4),
                const SizedBox(height: 8),
                _buildShimmerBox(width: 100, height: 12, borderRadius: 4),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCardShimmer() {
    return SizedBox(
      height: widget.height,
      child: ListView.separated(
        padding: widget.padding,
        scrollDirection: Axis.horizontal,
        itemCount: widget.itemCount,
        separatorBuilder: (_, __) => SizedBox(width: widget.spacing),
        itemBuilder: (_, __) => Container(
          width: 180,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildShimmerBox(width: 180, height: 100, borderRadius: 16),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildShimmerBox(width: 120, height: 14, borderRadius: 4),
                    const SizedBox(height: 8),
                    _buildShimmerBox(width: 80, height: 10, borderRadius: 4),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum ShimmerType { horizontal, grid, vertical, card }

/// Unified error/retry widget for consistent error states across the app
class UnifiedError extends StatelessWidget {
  const UnifiedError({
    super.key,
    required this.onRetry,
    this.message = 'حدث خطأ في التحميل',
    this.height,
    this.compact = false,
  });

  final VoidCallback onRetry;
  final String message;
  final double? height;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final content = compact ? _buildCompactError() : _buildFullError();

    if (height != null) {
      return SizedBox(height: height, child: content);
    }
    return content;
  }

  Widget _buildCompactError() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppPadding.p16,
          vertical: AppPadding.p8,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, color: ColorManager.error, size: 20),
            const SizedBox(width: 8),
            Text(
              message,
              style: getRegularStyle(
                color: ColorManager.darkGrey,
                fontSize: FontSize.s12,
              ),
            ),
            const SizedBox(width: 12),
            TextButton.icon(
              onPressed: onRetry,
              icon: Icon(Icons.refresh, size: 16, color: ColorManager.primary),
              label: Text(
                'إعادة',
                style: getSemiBoldStyle(
                  color: ColorManager.primary,
                  fontSize: FontSize.s12,
                ),
              ),
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFullError() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppPadding.p24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline, color: ColorManager.error, size: 40),
            const SizedBox(height: 12),
            Text(
              message,
              style: getSemiBoldStyle(
                color: ColorManager.darkGrey,
                fontSize: FontSize.s14,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh, size: 18),
              label: const Text('إعادة المحاولة'),
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorManager.primary,
                foregroundColor: ColorManager.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
