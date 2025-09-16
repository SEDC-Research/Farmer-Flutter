import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_icon_button.dart';
import '../../widgets/custom_image_view.dart';
import './widgets/vegetable_thumbnail_widget.dart';

class VegetableDetailScreen extends StatefulWidget {
  @override
  _VegetableDetailScreenState createState() => _VegetableDetailScreenState();
}

class _VegetableDetailScreenState extends State<VegetableDetailScreen> {
  double selectedQuantity = 1.5;
  double pricePerKg = 100.0;
  int selectedImageIndex = 0;

  List<String> vegetableImages = [
    ImageConstant.imgImg,
    ImageConstant.imgImg60x60,
    ImageConstant.imgImg62x62,
    ImageConstant.imgImg1,
    ImageConstant.imgImg2,
    ImageConstant.imgImg3
  ];

  void _incrementQuantity() {
    setState(() {
      selectedQuantity += 0.5;
    });
  }

  void _decrementQuantity() {
    if (selectedQuantity > 0.5) {
      setState(() {
        selectedQuantity -= 0.5;
      });
    }
  }

  void _selectImage(int index) {
    setState(() {
      selectedImageIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: appTheme.white_A700,
        body: SingleChildScrollView(
            child: Container(
                width: double.infinity,
                color: appTheme.gray_50,
                child: Column(children: [
                  // Header Section
                  Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: appTheme.white_A700,
                          border: Border(
                              bottom: BorderSide(
                                  color: appTheme.gray_100, width: 1.h)),
                          boxShadow: [
                            BoxShadow(
                                color: appTheme.black_900_0c,
                                offset: Offset(0, 1),
                                blurRadius: 2.h),
                          ]),
                      padding: EdgeInsets.fromLTRB(8.h, 12.h, 8.h, 10.h),
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                                onTap: () => Navigator.of(context).pop(),
                                child: CustomImageView(
                                    imagePath: ImageConstant.imgButton,
                                    width: 30.h,
                                    height: 44.h)),
                            Text('Vegetable Details',
                                style: TextStyleHelper
                                    .instance.title18SemiBoldInter),
                            CustomImageView(
                                imagePath: ImageConstant.imgButtonBlueGray300,
                                width: 34.h,
                                height: 44.h),
                          ])),

                  // Image Section
                  Container(
                      width: double.infinity,
                      color: appTheme.white_A700,
                      child: Column(spacing: 16.h, children: [
                        Container(
                            width: double.infinity,
                            height: 320.h,
                            child: Stack(children: [
                              CustomImageView(
                                  imagePath:
                                      vegetableImages[selectedImageIndex],
                                  width: double.infinity,
                                  height: 320.h,
                                  fit: BoxFit.cover),
                              Align(
                                  alignment: Alignment.topCenter,
                                  child: Container(
                                      width: double.infinity,
                                      margin: EdgeInsets.fromLTRB(
                                          16.h, 16.h, 16.h, 0),
                                      child: Column(spacing: 100.h, children: [
                                        Align(
                                            alignment: Alignment.topRight,
                                            child: Container(
                                                decoration: BoxDecoration(
                                                    color: appTheme.green_700,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.h)),
                                                padding: EdgeInsets.fromLTRB(
                                                    6.h, 2.h, 6.h, 2.h),
                                                child: Text('1/5',
                                                    style: TextStyleHelper
                                                        .instance
                                                        .body12MediumInter))),
                                        Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Container(
                                                  width: 26.h,
                                                  height: 40.h,
                                                  decoration: BoxDecoration(
                                                      color:
                                                          appTheme.colorCCFFFF,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12.h),
                                                      boxShadow: [
                                                        BoxShadow(
                                                            color: appTheme
                                                                .black_900_0c,
                                                            offset:
                                                                Offset(0, 10),
                                                            blurRadius: 15.h),
                                                      ]),
                                                  child: Center(
                                                      child: CustomImageView(
                                                          imagePath:
                                                              ImageConstant
                                                                  .imgArrowLeft,
                                                          width: 10.h,
                                                          height: 16.h))),
                                              Container(
                                                  width: 26.h,
                                                  height: 40.h,
                                                  decoration: BoxDecoration(
                                                      color:
                                                          appTheme.colorCCFFFF,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12.h),
                                                      boxShadow: [
                                                        BoxShadow(
                                                            color: appTheme
                                                                .black_900_0c,
                                                            offset:
                                                                Offset(0, 10),
                                                            blurRadius: 15.h),
                                                      ]),
                                                  child: Center(
                                                      child: CustomImageView(
                                                          imagePath:
                                                              ImageConstant
                                                                  .imgArrowRight,
                                                          width: 10.h,
                                                          height: 16.h))),
                                            ]),
                                      ]))),
                            ])),

                        // Thumbnail Images
                        Container(
                            margin: EdgeInsets.fromLTRB(16.h, 0, 22.h, 16.h),
                            child: Row(
                                spacing: 8.h,
                                children: List.generate(5, (index) {
                                  return GestureDetector(
                                      onTap: () => _selectImage(index + 1),
                                      child: VegetableThumbnailWidget(
                                          imagePath: vegetableImages[index + 1],
                                          isSelected:
                                              selectedImageIndex == index + 1));
                                }))),
                      ])),

                  // Product Details Section
                  Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: appTheme.white_A700,
                          border: Border(
                              bottom: BorderSide(
                                  color: appTheme.gray_100, width: 1.h))),
                      padding: EdgeInsets.fromLTRB(8.h, 24.h, 8.h, 22.h),
                      child: Column(
                          spacing: 14.h,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                                margin: EdgeInsets.only(left: 6.h),
                                child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                          child: Column(
                                              spacing: 2.h,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                            Text('Fresh Tomatoes',
                                                style: TextStyleHelper.instance
                                                    .headline24BoldInter),
                                            Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  CustomIconButton(
                                                      iconPath:
                                                          ImageConstant.imgSvg,
                                                      backgroundColor:
                                                          appTheme.green_50,
                                                      width: 24.h,
                                                      height: 24.h,
                                                      borderRadius: 12.h,
                                                      padding:
                                                          EdgeInsets.all(6.h)),
                                                  Container(
                                                      decoration: BoxDecoration(
                                                          color: appTheme
                                                              .green_700,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      12.h)),
                                                      padding:
                                                          EdgeInsets.fromLTRB(
                                                              8.h,
                                                              2.h,
                                                              8.h,
                                                              2.h),
                                                      margin: EdgeInsets.only(
                                                          left: 4.h),
                                                      child: Text('ORGANIC',
                                                          style: TextStyleHelper
                                                              .instance
                                                              .body12MediumInter)),
                                                  Container(
                                                      decoration: BoxDecoration(
                                                          color:
                                                              appTheme.blue_50,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      12.h)),
                                                      padding:
                                                          EdgeInsets.fromLTRB(
                                                              8.h,
                                                              2.h,
                                                              8.h,
                                                              2.h),
                                                      margin: EdgeInsets.only(
                                                          left: 8.h),
                                                      child: Text('CERTIFIED',
                                                          style: TextStyleHelper
                                                              .instance
                                                              .body12MediumInter
                                                              .copyWith(
                                                                  color: appTheme
                                                                      .blue_900))),
                                                ]),
                                          ])),
                                      Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          children: [
                                            Text('Rs.${pricePerKg.toInt()}',
                                                style: TextStyleHelper.instance
                                                    .headline24BoldInter
                                                    .copyWith(
                                                        color: appTheme
                                                            .green_700)),
                                            Text('per kg',
                                                style: TextStyleHelper.instance
                                                    .body14RegularInter),
                                          ]),
                                    ])),
                            Container(
                                margin: EdgeInsets.only(
                                    left: 6
                                        .h), // Modified: Added margin parameter to Container
                                child: Row(children: [
                                  CustomImageView(
                                      imagePath: ImageConstant.imgI,
                                      width: 12.h,
                                      height: 16.h),
                                  Container(
                                      margin: EdgeInsets.only(
                                          left: 4
                                              .h), // Modified: Moved margin to Container wrapping Text
                                      child: Text('Price updated 2 hours ago',
                                          style: TextStyleHelper
                                              .instance.body14RegularInter)),
                                ])),
                            Container(
                                width: 180.h,
                                decoration: BoxDecoration(
                                    color: appTheme.gray_50,
                                    borderRadius: BorderRadius.circular(8.h)),
                                padding:
                                    EdgeInsets.fromLTRB(12.h, 10.h, 12.h, 10.h),
                                margin: EdgeInsets.only(left: 6.h),
                                child: Column(
                                    spacing: 4.h,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text('Available',
                                          style: TextStyleHelper
                                              .instance.body14RegularInter),
                                      Text('25 kg',
                                          style: TextStyleHelper
                                              .instance.title16SemiBoldInter),
                                    ])),
                          ])),

                  // Farmer Details Section
                  Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: appTheme.white_A700,
                          border: Border(
                              bottom: BorderSide(
                                  color: appTheme.gray_100, width: 8.h))),
                      padding: EdgeInsets.fromLTRB(16.h, 16.h, 16.h, 8.h),
                      margin: EdgeInsets.only(top: 6.h),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Farmer Details',
                                style: TextStyleHelper
                                    .instance.title18SemiBoldRoboto),
                            Container(
                                margin: EdgeInsets.only(top: 14.h),
                                child: Row(spacing: 12.h, children: [
                                  CustomImageView(
                                      imagePath: ImageConstant.imgImg48x48,
                                      width: 48.h,
                                      height: 48.h,
                                      radius: BorderRadius.circular(24.h)),
                                  Expanded(
                                      child: Column(
                                          spacing: 2.h,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                        Text('Rajesh Kumar',
                                            style: TextStyleHelper.instance
                                                .title16SemiBoldRoboto),
                                        Text('Joined 5 months ago',
                                            style: TextStyleHelper
                                                .instance.body14RegularRoboto),
                                      ])),
                                ])),
                            Container(
                                margin: EdgeInsets.only(top: 16.h),
                                child: Row(
                                    spacing: 12.h,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                          margin: EdgeInsets.only(top: 2.h),
                                          child: CustomImageView(
                                              imagePath:
                                                  ImageConstant.imgIBlueGray300,
                                              width: 12.h,
                                              height: 24.h)),
                                      Expanded(
                                          child: Column(
                                              spacing: 2.h,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                            Text('Farm Address',
                                                style: TextStyleHelper.instance
                                                    .title16MediumRoboto),
                                            Text(
                                                'Village Khandwa, Tehsil Maheshwar, District',
                                                style: TextStyleHelper.instance
                                                    .body14RegularRoboto),
                                            Text('Khargone, MP 451221',
                                                style: TextStyleHelper.instance
                                                    .body14RegularRoboto),
                                          ])),
                                    ])),
                            Container(
                                margin: EdgeInsets.only(
                                    top: 16
                                        .h), // Modified: Added margin parameter to Container
                                child: Row(children: [
                                  CustomImageView(
                                      imagePath:
                                          ImageConstant.imgIBlueGray30024x16,
                                      width: 16.h,
                                      height: 24.h),
                                  Text('Distance:',
                                      style: TextStyleHelper
                                          .instance.title16MediumRoboto),
                                  Container(
                                      margin: EdgeInsets.only(
                                          left: 2
                                              .h), // Modified: Moved margin to Container wrapping Text
                                      child: Text('2.5 km away',
                                          style: TextStyleHelper
                                              .instance.title16SemiBoldRoboto
                                              .copyWith(
                                                  color: appTheme.green_700))),
                                ])),
                            Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                    color: appTheme.gray_100_01,
                                    border: Border.all(
                                        color: appTheme.blue_100, width: 1.h),
                                    borderRadius: BorderRadius.circular(8.h)),
                                padding: EdgeInsets.symmetric(vertical: 12.h),
                                margin: EdgeInsets.fromLTRB(0, 20.h, 0, 4.h),
                                child: Row(
                                    spacing: 22.h,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      CustomImageView(
                                          imagePath: ImageConstant.imgIBlue800,
                                          width: 14.h,
                                          height: 20.h),
                                      Text('Call Farmer: 077 123 4567',
                                          style: TextStyleHelper
                                              .instance.title16MediumInter),
                                    ])),
                          ])),

                  // Quantity Selection Section
                  Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: appTheme.white_A700,
                          border: Border(
                              bottom: BorderSide(
                                  color: appTheme.gray_100, width: 1.h))),
                      padding: EdgeInsets.fromLTRB(12.h, 24.h, 12.h, 24.h),
                      child: Column(
                          spacing: 14.h,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Select Quantity',
                                style: TextStyleHelper
                                    .instance.title18SemiBoldInter),
                            Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                    color: appTheme.gray_50,
                                    borderRadius: BorderRadius.circular(8.h)),
                                padding:
                                    EdgeInsets.fromLTRB(16.h, 14.h, 16.h, 14.h),
                                child: Row(children: [
                                  GestureDetector(
                                      onTap: _decrementQuantity,
                                      child: Container(
                                          width: 40.h,
                                          height: 40.h,
                                          decoration: BoxDecoration(
                                              color: appTheme.white_A700,
                                              border: Border.all(
                                                  color: appTheme.gray_200,
                                                  width: 1.h),
                                              borderRadius:
                                                  BorderRadius.circular(20.h)),
                                          child: Center(
                                              child: CustomImageView(
                                                  imagePath: ImageConstant
                                                      .imgIBlueGray700,
                                                  width: 14.h,
                                                  height: 24.h)))),
                                  Expanded(
                                      child: Column(children: [
                                    Text(selectedQuantity.toString(),
                                        style: TextStyleHelper
                                            .instance.headline24BoldInter,
                                        textAlign: TextAlign.center),
                                    Text('kg',
                                        style: TextStyleHelper
                                            .instance.body14RegularInter,
                                        textAlign: TextAlign.center),
                                  ])),
                                  GestureDetector(
                                      onTap: _incrementQuantity,
                                      child: Container(
                                          width: 40.h,
                                          height: 40.h,
                                          decoration: BoxDecoration(
                                              color: appTheme.white_A700,
                                              border: Border.all(
                                                  color: appTheme.gray_200,
                                                  width: 1.h),
                                              borderRadius:
                                                  BorderRadius.circular(20.h)),
                                          child: Center(
                                              child: CustomImageView(
                                                  imagePath: ImageConstant
                                                      .imgIBlueGray70024x14,
                                                  width: 14.h,
                                                  height: 24.h)))),
                                ])),
                            Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('Total Amount:',
                                      style: TextStyleHelper
                                          .instance.title18MediumInter),
                                  Text(
                                      'Rs.${(selectedQuantity * pricePerKg).toInt()}',
                                      style: TextStyleHelper
                                          .instance.title20BoldInter),
                                ]),
                          ])),

                  // How it works Section
                  Container(
                      decoration: BoxDecoration(
                          color: appTheme.yellow_50,
                          border:
                              Border.all(color: appTheme.amber_200, width: 1.h),
                          borderRadius: BorderRadius.circular(8.h)),
                      padding: EdgeInsets.fromLTRB(16.h, 14.h, 16.h, 14.h),
                      margin: EdgeInsets.fromLTRB(16.h, 16.h, 16.h, 0),
                      child: Row(
                          spacing: 12.h,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                                margin: EdgeInsets.only(top: 2.h),
                                child: CustomImageView(
                                    imagePath: ImageConstant.imgIOrange800,
                                    width: 18.h,
                                    height: 28.h)),
                            Expanded(
                                child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                  Text('How it works:',
                                      style: TextStyleHelper
                                          .instance.title16SemiBoldInter
                                          .copyWith(
                                              color: appTheme.deep_orange_900)),
                                  Container(
                                      margin: EdgeInsets.only(top: 10.h),
                                      child: Text(
                                          '• Visit the farm to inspect vegetables',
                                          style: TextStyleHelper
                                              .instance.body14RegularInter
                                              .copyWith(
                                                  color: appTheme
                                                      .deep_orange_900_01))),
                                  Container(
                                      margin: EdgeInsets.only(top: 4.h),
                                      child: Text(
                                          '• Request to buy after inspection',
                                          style: TextStyleHelper
                                              .instance.body14RegularInter
                                              .copyWith(
                                                  color: appTheme
                                                      .deep_orange_900_01))),
                                  Container(
                                      margin: EdgeInsets.only(top: 4.h),
                                      child: Text(
                                          '• Farmer will approve your order',
                                          style: TextStyleHelper
                                              .instance.body14RegularInter
                                              .copyWith(
                                                  color: appTheme
                                                      .deep_orange_900_01))),
                                  Container(
                                      margin: EdgeInsets.only(top: 4.h),
                                      child: Text(
                                          '• Pay directly to the farmer',
                                          style: TextStyleHelper
                                              .instance.body14RegularInter
                                              .copyWith(
                                                  color: appTheme
                                                      .deep_orange_900_01))),
                                ])),
                          ])),

                  // Request to Buy Button
                  Container(
                      width: double.infinity,
                      color: appTheme.white_A700,
                      padding: EdgeInsets.fromLTRB(16.h, 16.h, 16.h, 16.h),
                      margin: EdgeInsets.only(top: 2.h),
                      child: GestureDetector(
                          onTap: () {
                            // Handle request to buy action
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                content: Text(
                                    'Request to buy submitted successfully!'),
                                backgroundColor: appTheme.green_700));
                          },
                          child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                  color: appTheme.green_700,
                                  borderRadius: BorderRadius.circular(8.h),
                                  boxShadow: [
                                    BoxShadow(
                                        color: appTheme.black_900_0c,
                                        offset: Offset(0, 10),
                                        blurRadius: 15.h),
                                  ]),
                              padding: EdgeInsets.symmetric(vertical: 14.h),
                              child: Row(
                                  spacing: 10.h,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    CustomImageView(
                                        imagePath: ImageConstant.imgVector,
                                        width: 16.h,
                                        height: 16.h),
                                    Text('Request to Buy',
                                        style: TextStyleHelper
                                            .instance.title18SemiBoldInter
                                            .copyWith(
                                                color: appTheme.white_A700)),
                                  ])))),
                ]))));
  }
}
