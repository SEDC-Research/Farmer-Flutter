import 'package:flutter/material.dart';

import '../../../widgets/custom_image_view.dart';

import '../../../core/app_export.dart';

class VegetableThumbnailWidget extends StatelessWidget {
  final String imagePath;
  final bool isSelected;

  VegetableThumbnailWidget({
    Key? key,
    required this.imagePath,
    this.isSelected = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 64.h,
      height: 64.h,
      decoration: BoxDecoration(
        border: Border.all(
          color: isSelected ? Color(0xFF16A34A) : appTheme.gray_200,
          width: isSelected ? 2.h : 1.h,
        ),
        borderRadius: BorderRadius.circular(8.h),
      ),
      child: Center(
        child: CustomImageView(
          imagePath: imagePath,
          width: isSelected ? 60.h : 62.h,
          height: isSelected ? 60.h : 62.h,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
