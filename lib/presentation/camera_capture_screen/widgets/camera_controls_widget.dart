import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class CameraControlsWidget extends StatelessWidget {
  final VoidCallback onCapture;
  final VoidCallback onGallery;
  final bool isUploading;

  const CameraControlsWidget({
    super.key,
    required this.onCapture,
    required this.onGallery,
    required this.isUploading,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          GestureDetector(
            onTap: onGallery,
            child: Container(
              width: 15.w,
              height: 15.w,
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(2.w),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.5),
                  width: 2,
                ),
              ),
              child: CustomIconWidget(
                iconName: 'photo_library',
                color: Colors.white,
                size: 7.w,
              ),
            ),
          ),
          GestureDetector(
            onTap: isUploading ? null : onCapture,
            child: Container(
              width: 20.w,
              height: 20.w,
              decoration: BoxDecoration(
                color: isUploading
                    ? theme.colorScheme.primary.withValues(alpha: 0.5)
                    : theme.colorScheme.primary,
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white,
                  width: 4,
                ),
                boxShadow: [
                  BoxShadow(
                    color: theme.colorScheme.primary.withValues(alpha: 0.5),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: isUploading
                  ? Center(
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 3,
                      ),
                    )
                  : CustomIconWidget(
                      iconName: 'camera_alt',
                      color: Colors.white,
                      size: 9.w,
                    ),
            ),
          ),
          SizedBox(width: 15.w),
        ],
      ),
    );
  }
}
