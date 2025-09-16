import 'package:flutter/material.dart';

import '../core/app_export.dart';
import './custom_image_view.dart';

/**
 * CustomLocationTextField - A reusable text input field component with customizable styling
 * 
 * Features:
 * - Form validation support
 * - Customizable hint text and suffix icon
 * - Responsive design with proper scaling
 * - Material Design styling with rounded borders
 * - Support for different colors and styling options
 * 
 * @param hintText - Placeholder text displayed in the input field
 * @param suffixIconPath - Path to the suffix icon image (SVG/PNG supported)
 * @param fillColor - Background color of the input field
 * @param borderColor - Border color of the input field
 * @param controller - Text editing controller for the input field
 * @param validator - Validation function for form validation
 * @param onChanged - Callback function triggered when text changes
 * @param margin - External spacing around the component
 */
class CustomLocationTextField extends StatelessWidget {
  CustomLocationTextField({
    Key? key,
    this.hintText,
    this.suffixIconPath,
    this.fillColor,
    this.borderColor,
    this.controller,
    this.validator,
    this.onChanged,
    this.margin,
  }) : super(key: key);

  /// Placeholder text displayed when the field is empty
  final String? hintText;

  /// Path to the suffix icon image
  final String? suffixIconPath;

  /// Background color of the input field
  final Color? fillColor;

  /// Border color of the input field
  final Color? borderColor;

  /// Controller for managing the text input
  final TextEditingController? controller;

  /// Validation function for form validation
  final String? Function(String?)? validator;

  /// Callback function when text changes
  final Function(String)? onChanged;

  /// External margin around the component
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin ?? EdgeInsets.only(top: 16.h),
      child: TextFormField(
        controller: controller,
        validator: validator,
        onChanged: onChanged,
        style: TextStyleHelper.instance.title16RegularPoppins
            .copyWith(color: appTheme.blackCustom),
        decoration: InputDecoration(
          hintText: hintText ?? "Enter location",
          hintStyle: TextStyleHelper.instance.title16RegularPoppins,
          filled: true,
          fillColor: fillColor ?? appTheme.whiteCustom,
          contentPadding: EdgeInsets.only(
            top: 14.h,
            right: 28.h,
            bottom: 14.h,
            left: 16.h,
          ),
          suffixIcon: suffixIconPath != null
              ? Padding(
                  padding: EdgeInsets.only(right: 16.h),
                  child: CustomImageView(
                    imagePath: suffixIconPath!,
                    height: 18.h,
                    width: 12.h,
                  ),
                )
              : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.h),
            borderSide: BorderSide(
              color: borderColor ?? Color(0x0C000000),
              width: 1.h,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.h),
            borderSide: BorderSide(
              color: borderColor ?? Color(0x0C000000),
              width: 1.h,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.h),
            borderSide: BorderSide(
              color: borderColor ?? Color(0x0C000000),
              width: 1.h,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.h),
            borderSide: BorderSide(
              color: appTheme.redCustom,
              width: 1.h,
            ),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.h),
            borderSide: BorderSide(
              color: appTheme.redCustom,
              width: 1.h,
            ),
          ),
        ),
      ),
    );
  }
}
