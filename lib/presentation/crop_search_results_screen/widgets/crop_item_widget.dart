import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../models/crop_model.dart';
import '../../../widgets/custom_image_view.dart';
import '../crop_search_results_screen.dart' as screen;

// Modified: Import CropModel from parent screen

class CropItemWidget extends StatelessWidget {
  final CropModel crop;
  final VoidCallback? onTap;
  final VoidCallback? onBookmarkTap;

  CropItemWidget({
    Key? key,
    required this.crop,
    this.onTap,
    this.onBookmarkTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(1.h),
        decoration: BoxDecoration(
          color: appTheme.whiteCustom,
          border: Border.all(color: screen.appTheme.gray_100, width: 1.h),
          borderRadius: BorderRadius.circular(12.h),
          boxShadow: [
            BoxShadow(
              color: appTheme.black_900_0c,
              blurRadius: 2.h,
              offset: Offset(0, 1.h),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildImageSection(),
            SizedBox(width: 16.h),
            Expanded(child: _buildContentSection()),
          ],
        ),
      ),
    );
  }

  Widget _buildImageSection() {
    return Column(
      children: [
        CustomImageView(
          imagePath: crop.image ?? '',
          width: 96.h,
          height: 96.h,
          fit: BoxFit.cover,
        ),
        SizedBox(height: crop.hasDiscount ?? false ? 26.h : 34.h),
        if (crop.hasDiscount ?? false) ...[
          Container(
            padding: EdgeInsets.symmetric(horizontal: 6.h, vertical: 2.h),
            margin: EdgeInsets.symmetric(horizontal: 3.h),
            decoration: BoxDecoration(
              color: appTheme.yellow_100,
              borderRadius: BorderRadius.circular(12.h),
            ),
            child: Text(
              crop.discountText ?? '',
              style: TextStyleHelper.instance.body12RegularRoboto,
            ),
          ),
          SizedBox(height: 2.h),
        ],
        Container(
          padding: EdgeInsets.symmetric(horizontal: 8.h),
          margin: EdgeInsets.symmetric(horizontal: 16.h),
          decoration: BoxDecoration(
            color: Color(crop.categoryColor ?? 0xFFDCFCE7),
            borderRadius: BorderRadius.circular(12.h),
          ),
          child: Text(
            crop.category ?? '',
            style: TextStyleHelper.instance.body12RegularPoppins
                .copyWith(color: Color(crop.categoryTextColor ?? 0xFF166534)),
          ),
        ),
      ],
    );
  }

  Widget _buildContentSection() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTitleRow(),
          SizedBox(height: 4.h),
          _buildFarmerInfo(),
          SizedBox(height: 6.h),
          _buildLocationInfo(),
          SizedBox(height: 6.h),
          _buildPriceAndAction(),
        ],
      ),
    );
  }

  Widget _buildTitleRow() {
    return Row(
      children: [
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(top: 6.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  crop.title ?? '',
                  style: TextStyleHelper.instance.title16SemiBoldPoppins,
                ),
                SizedBox(height: 8.h),
                _buildFarmerInfo(),
              ],
            ),
          ),
        ),
        GestureDetector(
          onTap: onBookmarkTap,
          child: CustomImageView(
            imagePath: (crop.isBookmarked ?? false)
                ? ImageConstant.imgButtonRed300
                : ImageConstant.imgButtonBlueGray30040x32,
            width: 32.h,
            height: 40.h,
          ),
        ),
      ],
    );
  }

  Widget _buildFarmerInfo() {
    return Row(
      children: [
        CustomImageView(
          imagePath: ImageConstant.imgIBlueGray30016x10,
          width: 10.h,
          height: 16.h,
        ),
        SizedBox(width: 4.h),
        Text(
          crop.farmerName ?? '',
          style: TextStyleHelper.instance.body14RegularPoppins,
        ),
      ],
    );
  }

  Widget _buildLocationInfo() {
    return Row(
      children: [
        CustomImageView(
          imagePath: ImageConstant.imgIBlueGray300,
          width: 8.h,
          height: 16.h,
        ),
        SizedBox(width: 4.h),
        Text(
          crop.location ?? '',
          style: TextStyleHelper.instance.body14RegularPoppins,
        ),
        if (crop.distance != null) ...[
          SizedBox(width: 2.h),
          Text(
            '• ${crop.distance}',
            style: TextStyleHelper.instance.body12RegularMontserrat,
          ),
        ],
      ],
    );
  }

  Widget _buildPriceAndAction() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                crop.price ?? '',
                style: TextStyleHelper.instance.title18BoldPoppins,
              ),
              Text(
                crop.updatedTime ?? '',
                style: TextStyleHelper.instance.body12RegularPoppins
                    .copyWith(color: appTheme.gray_600),
              ),
            ],
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 24.h, vertical: 6.h),
          decoration: BoxDecoration(
            color: appTheme.green_700,
            borderRadius: BorderRadius.circular(8.h),
          ),
          child: Column(
            children: [
              Text(
                'View',
                style: TextStyleHelper.instance.body14MediumPoppins,
              ),
              Text(
                'Details',
                style: TextStyleHelper.instance.body14MediumPoppins,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
