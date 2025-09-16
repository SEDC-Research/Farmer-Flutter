import 'package:flutter/material.dart';

import '../core/app_export.dart';
import './custom_image_view.dart';

/**
 * CustomSearchButton - A flexible search button component with configurable icon positioning
 * 
 * This component provides a customizable button with search functionality, supporting:
 * - Left or right icon positioning
 * - Custom text styling and colors
 * - Configurable padding and shadows
 * - Responsive design with SizeUtils
 * 
 * @param text - The button text content
 * @param onPressed - Callback function when button is pressed
 * @param iconPath - Path to the icon image (optional)
 * @param iconPosition - Position of icon (left or right)
 * @param textColor - Color of the button text
 * @param fontWeight - Font weight of the text
 * @param padding - Custom padding for the button
 */
class CustomSearchButton extends StatelessWidget {
  CustomSearchButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.iconPath,
    this.iconPosition,
    this.textColor,
    this.fontWeight,
    this.padding,
  }) : super(key: key);

  /// The text content displayed on the button
  final String text;

  /// Callback function triggered when button is pressed
  final VoidCallback? onPressed;

  /// Path to the icon image
  final String? iconPath;

  /// Position of the icon (left or right)
  final CustomIconPosition? iconPosition;

  /// Color of the button text
  final Color? textColor;

  /// Font weight of the button text
  final FontWeight? fontWeight;

  /// Custom padding for the button content
  final EdgeInsets? padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: appTheme.whiteCustom,
        borderRadius: BorderRadius.circular(12.h),
        boxShadow: [
          BoxShadow(
            color: appTheme.black_900_0c,
            blurRadius: 15.h,
            offset: Offset(0, 10.h),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: appTheme.transparentCustom,
          shadowColor: appTheme.transparentCustom,
          elevation: 0,
          padding: padding ??
              EdgeInsets.symmetric(
                vertical: 16.h,
                horizontal: 16.h,
              ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.h),
          ),
        ),
        child: _buildButtonContent(),
      ),
    );
  }

  Widget _buildButtonContent() {
    final hasLeftIcon = iconPath != null &&
        (iconPosition == CustomIconPosition.left || iconPosition == null);
    final hasRightIcon =
        iconPath != null && iconPosition == CustomIconPosition.right;

    return Row(
      children: [
        if (hasLeftIcon) ...[
          CustomImageView(
            imagePath: iconPath!,
            height: 24.h,
            width: 16.h,
          ),
          SizedBox(width: 12.h),
        ],
        Expanded(
          child: Text(
            text,
            style: TextStyleHelper.instance.title16Poppins
                .copyWith(color: textColor ?? Color(0xFFADAEBC), height: 1.5),
            textAlign: TextAlign.left,
          ),
        ),
        if (hasRightIcon) ...[
          SizedBox(width: 12.h),
          CustomImageView(
            imagePath: iconPath!,
            height: 24.h,
            width: 16.h,
          ),
        ],
      ],
    );
  }
}

/// Enum for icon positioning in the search button
enum CustomIconPosition {
  left,
  right,
}
