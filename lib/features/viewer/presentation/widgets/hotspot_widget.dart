import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../domain/models/hotspot_model.dart';

class HotspotWidget extends StatelessWidget {
  final HotspotModel hotspot;
  final int currentFrame;
  final VoidCallback onTap;

  const HotspotWidget({
    super.key,
    required this.hotspot,
    required this.currentFrame,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (!hotspot.isVisible) return const SizedBox.shrink();

    // Get position for current frame
    final position = hotspot.getPositionForFrame(currentFrame);

    return AnimatedPositioned(
      duration: const Duration(milliseconds: 150),
      curve: Curves.easeOutCubic,
      left: position.x * ScreenUtil().screenWidth,
      top: position.y * ScreenUtil().screenHeight,
      child: GestureDetector(
        onTap: onTap,
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: const Duration(milliseconds: 300),
          builder: (context, value, child) {
            return Transform.scale(scale: value, child: child);
          },
          child: Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
              borderRadius: BorderRadius.circular(20.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(Icons.info_outline, color: Colors.white, size: 10.w),
          ),
        ),
      ),
    );
  }
}
