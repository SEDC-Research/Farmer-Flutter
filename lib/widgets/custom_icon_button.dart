import 'package:flutter/material.dart';

import '../core/app_export.dart';
import './custom_image_view.dart';

/**
 * CustomIconButton - A reusable icon button component with customizable styling
 * 
 * Features:
 * - Customizable icon path (SVG, PNG, network images)
 * - Configurable background color and dimensions
 * - Adjustable padding and border radius
 * - Responsive design using SizeUtils
 * - Tap handling with callback function
 * 
 * @param iconPath - Path to the icon (SVG/PNG/Network URL)
 * @param onTap - Callback function when button is tapped
 * @param backgroundColor - Background color of the button
 * @param width - Width of the button
 * @param height - Height of the button
 * @param iconSize - Size of the icon
 * @param padding - Internal padding of the button
 * @param borderRadius - Border radius of the button
 * @param margin - External margin of the button
 */
class CustomIconButton extends StatelessWidget {
  CustomIconButton({
    Key? key,
    this.iconPath,
    this.onTap,
    this.backgroundColor,
    this.width,
    this.height,
    this.iconSize,
    this.padding,
    this.borderRadius,
    this.margin,
  }) : super(key: key);

  /// Path to the icon (SVG, PNG, Network URL, etc.)
  final String? iconPath;

  /// Callback function triggered when the button is tapped
  final VoidCallback? onTap;

  /// Background color of the icon button
  final Color? backgroundColor;

  /// Width of the icon button
  final double? width;

  /// Height of the icon button
  final double? height;

  /// Size of the icon inside the button
  final double? iconSize;

  /// Internal padding of the button
  final EdgeInsetsGeometry? padding;

  /// Border radius of the button
  final double? borderRadius;

  /// External margin of the button
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      child: Material(
        color: backgroundColor ?? Color(0xFFDCFCE7),
        borderRadius: BorderRadius.circular(borderRadius ?? 12.h),
        child: InkWell(
          borderRadius: BorderRadius.circular(borderRadius ?? 12.h),
          onTap: onTap,
          child: Container(
            width: width ?? 24.h,
            height: height ?? 24.h,
            padding: padding ?? EdgeInsets.all(6.h),
            child: Center(
              child: CustomImageView(
                imagePath: iconPath ?? ImageConstant.imgSvg,
                width: iconSize ?? (width != null ? (width! - 12.h) : 12.h),
                height: iconSize ?? (height != null ? (height! - 12.h) : 12.h),
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
