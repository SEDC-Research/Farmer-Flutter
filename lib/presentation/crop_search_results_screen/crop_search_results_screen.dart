import 'package:flutter/material.dart';

// Placeholder classes to make the code runnable
// In your actual project, these will be defined elsewhere
class ImageConstant {
  static String imgImg96x96 = 'assets/images/img_96x96.png';
  static String imgImg4 = 'assets/images/img_4.png';
  static String imgImg5 = 'assets/images/img_5.png';
  static String imgImg6 = 'assets/images/img_6.png';
  static String imgIBlueGray70024x14 =
      'assets/images/img_i_blue_gray_700_24x14.png';
  static String imgButtonBlueGray800 =
      'assets/images/img_button_blue_gray_800.png';
  static String imgIGreen700 = 'assets/images/img_i_green_700.png';
  static String imgButtonBlueGray80040x30 =
      'assets/images/img_button_blue_gray_800_40x30.png';
  static String imgSearch = 'assets/images/img_search.png';
  static String imgIBlueGray300 = 'assets/images/img_i_blue_gray_300.png';
  static String imgI24x16 = 'assets/images/img_i_24x16.png';
  static String imgSearchGreen700 = 'assets/images/img_search_green_700.png';
  static String imgIWhiteA700 = 'assets/images/img_i_white_a700.png';
  static String imgPlusCircle = 'assets/images/img_plus_circle.png';
}

class AppRoutes {
  static const String vegetableDetailScreen = '/vegetable_detail_screen';
}

class appTheme {
  static Color gray_50 = Color(0xFFF9FAFB);
  static Color whiteCustom = Colors.white;
  static Color black_900_0c = Color(0xFF000000);
  static Color gray_100 = Color(0xFFF3F4F6);
  static Color green_50 = Color(0xFFF0FDF4);
  static Color blue_gray_200 = Color(0xFFBCC4CC);
  static Color green_700 = Color(0xFF16A34A);
  static Color blue_gray_800 = Color(0xFF1F2937);
}

class TextStyleHelper {
  static TextStyle get title20BoldPoppins => const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        fontFamily: 'Poppins',
      );
  static TextStyle get headline24BoldPoppins => const TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        fontFamily: 'Poppins',
        color: Colors.white,
      );
  static TextStyle get title16RegularPoppins => const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        fontFamily: 'Poppins',
      );
  static TextStyle get title16MediumMontserrat => const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        fontFamily: 'Montserrat',
      );
  static TextStyle get body14Poppins => const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        fontFamily: 'Poppins',
      );
  static TextStyle get title18SemiBoldPoppins => const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        fontFamily: 'Poppins',
      );
  static TextStyle get body14RegularPoppins => const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        fontFamily: 'Poppins',
      );
}

class CustomBottomBar extends StatelessWidget {
  const CustomBottomBar({
    Key? key,
    required this.bottomBarItemList,
    required this.selectedIndex,
    required this.onChanged,
    required this.centerWidget,
  }) : super(key: key);

  final List<dynamic> bottomBarItemList;
  final int selectedIndex;
  final ValueChanged<int> onChanged;
  final Widget centerWidget;

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}

class CustomImageView extends StatelessWidget {
  const CustomImageView({
    Key? key,
    required this.imagePath,
    this.width,
    this.height,
  }) : super(key: key);

  final String imagePath;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}

class CustomSearchButton extends StatelessWidget {
  const CustomSearchButton({
    Key? key,
    required this.text,
    required this.iconPath,
    required this.textColor,
    required this.fontWeight,
    required this.onPressed,
  }) : super(key: key);

  final String text;
  final String iconPath;
  final Color textColor;
  final FontWeight fontWeight;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}

class CustomLocationTextField extends StatelessWidget {
  const CustomLocationTextField({
    Key? key,
    required this.hintText,
    required this.suffixIconPath,
  }) : super(key: key);

  final String hintText;
  final String suffixIconPath;

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}

// Corrected CropItemWidget
class CropItemWidget extends StatelessWidget {
  const CropItemWidget({
    Key? key,
    required this.crop,
    required this.onTap,
    required this.onBookmarkTap,
  }) : super(key: key);

  final CropModel crop;
  final VoidCallback onTap;
  final VoidCallback onBookmarkTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      // Your widget's layout logic here
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Display the crop title
          Text(crop.title ?? ''),
          const SizedBox(height: 8),

          // Display the farmer's name only once
          Text(
            'Farmer: ${crop.farmerName ?? ''}', // This is where you would display the name
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),

          // Display other crop details like price, location, etc.
          Text('Price: ${crop.price ?? ''}'),
          Text('Location: ${crop.location ?? ''}'),
        ],
      ),
    );
  }
}

// Your original code begins here
class CropSearchResultsScreen extends StatelessWidget {
  CropSearchResultsScreen({Key? key}) : super(key: key);

  final List<CropModel> cropsList = [
    CropModel(
      image: ImageConstant.imgImg96x96,
      title: 'Fresh Tomatoes',
      farmerName: 'Ram Singh',
      location: 'Punjab, India',
      distance: '12 km away',
      price: 'Rs.45/kg',
      updatedTime: 'Updated 2 hours ago',
      category: 'Organic',
      categoryColor: 0xFFDCFCE7,
      categoryTextColor: 0xFF166534,
      isBookmarked: false,
    ),
    CropModel(
      image: ImageConstant.imgImg4,
      title: 'Hot Dragon - Nai Miris',
      farmerName: 'Suresh Kumar',
      location: 'Peradeniya, Kandy',
      distance: '12 km away',
      price: 'Rs.85/kg',
      updatedTime: 'Updated 1 hour ago',
      category: 'Best Seller',
      categoryColor: 0xFFDBEAFE,
      categoryTextColor: 0xFF1E40AF,
      isBookmarked: true,
    ),
    CropModel(
      image: ImageConstant.imgImg5,
      title: 'Wheat Grain',
      farmerName: 'Mohan Lal',
      location: 'Uttar Pradesh, India',
      distance: '5 km away',
      price: 'Rs.32/kg',
      updatedTime: 'Updated 30 minutes ago',
      category: 'Organic',
      categoryColor: 0xFFDCFCE7,
      categoryTextColor: 0xFF166534,
      isBookmarked: true,
      hasDiscount: true,
      discountText: '30% Low Price',
    ),
    CropModel(
      image: ImageConstant.imgImg6,
      title: 'Red Onions',
      farmerName: 'Ravi Sharma',
      location: 'Maharashtra, India',
      distance: '500 m away',
      price: 'Rs.28/kg',
      updatedTime: 'Updated 4 hours ago',
      category: 'Organic',
      categoryColor: 0xFFDCFCE7,
      categoryTextColor: 0xFF166534,
      isBookmarked: false,
    ),
  ];

  final List<String> filterOptions = ['All', 'Organic', 'Nearby', 'Best Price'];
  final int selectedFilterIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: appTheme.gray_50,
        ),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHorizontalScrollSection(
                        context), // Modified: Added context parameter
                    SizedBox(height: 6),
                    _buildMainContent(
                        context), // Modified: Added context parameter
                  ],
                ),
              ),
            ),
            _buildBottomNavigation(),
          ],
        ),
      ),
    );
  }

  Widget _buildHorizontalScrollSection(BuildContext context) {
    // Modified: Added context parameter
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildSideMenu(),
          _buildMainSection(),
        ],
      ),
    );
  }

  Widget _buildSideMenu() {
    return Container(
      width: 76,
      height: 88,
      decoration: BoxDecoration(
        color: appTheme.whiteCustom,
        boxShadow: [
          BoxShadow(
            color: appTheme.black_900_0c,
            blurRadius: 25,
            offset: Offset(0, 25),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: appTheme.gray_100,
                  width: 1,
                ),
              ),
            ),
            child: Center(
              child: CustomImageView(
                imagePath: ImageConstant.imgIBlueGray70024x14,
                width: 28,
                height: 40,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMainSection() {
    return Container(
      width: 390,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          _buildSearchSection(),
          _buildFilterSection(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: appTheme.whiteCustom,
        border: Border(
          bottom: BorderSide(
            color: appTheme.gray_100,
            width: 1,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: appTheme.black_900_0c,
            blurRadius: 2,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        children: [
          CustomImageView(
            imagePath: ImageConstant.imgButtonBlueGray800,
            width: 30,
            height: 40,
          ),
          Spacer(),
          CustomImageView(
            imagePath: ImageConstant.imgIGreen700,
            width: 20,
            height: 28,
          ),
          SizedBox(width: 8),
          Text(
            'The Farmer',
            style: TextStyleHelper.title20BoldPoppins,
          ),
          Spacer(),
          CustomImageView(
            imagePath: ImageConstant.imgButtonBlueGray80040x30,
            width: 30,
            height: 40,
          ),
        ],
      ),
    );
  }

  Widget _buildSearchSection() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [Color(0xFF16A34A), Color(0xFF22C55E)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Find Fresh Crops',
            style: TextStyleHelper.headline24BoldPoppins,
          ),
          SizedBox(height: 6),
          Text(
            'Connect directly with local farmers',
            style: TextStyleHelper.title16RegularPoppins
                .copyWith(color: appTheme.green_50),
          ),
          SizedBox(height: 24),
          CustomSearchButton(
            text: 'Search vegetable(e.g.,Tomato, Rice)',
            iconPath: ImageConstant.imgSearch,
            textColor: appTheme.blue_gray_200,
            fontWeight: FontWeight.w400,
            onPressed: () {},
          ),
          SizedBox(height: 16),
          CustomLocationTextField(
            hintText: 'Enter location',
            suffixIconPath: ImageConstant.imgIBlueGray300,
          ),
          SizedBox(height: 16),
          _buildQuantitySelector(),
          SizedBox(height: 16),
          CustomSearchButton(
            text: 'Search Crops',
            iconPath: ImageConstant.imgSearchGreen700,
            textColor: appTheme.green_700,
            fontWeight: FontWeight.w600,
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildQuantitySelector() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: appTheme.whiteCustom,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: appTheme.black_900_0c,
            blurRadius: 15,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Text(
            'Quantity in KG',
            style: TextStyleHelper.title16RegularPoppins,
          ),
          Spacer(),
          Text(
            'kg',
            style: TextStyleHelper.title16MediumMontserrat,
          ),
          SizedBox(width: 6),
          CustomImageView(
            imagePath: ImageConstant.imgI24x16,
            width: 16,
            height: 24,
          ),
        ],
      ),
    );
  }

  Widget _buildFilterSection() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: appTheme.whiteCustom,
        border: Border(
          bottom: BorderSide(
            color: appTheme.gray_100,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: List.generate(filterOptions.length, (index) {
          bool isSelected = index == selectedFilterIndex;
          return Container(
            margin: EdgeInsets.only(
                right: index < filterOptions.length - 1 ? 12 : 0),
            child: _buildFilterChip(filterOptions[index], isSelected),
          );
        }),
      ),
    );
  }

  Widget _buildFilterChip(String text, bool isSelected) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 12,
        vertical: isSelected ? 6 : 4,
      ),
      decoration: BoxDecoration(
        color: isSelected ? Color(0xFF16A34A) : appTheme.gray_100,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isSelected) ...[
            CustomImageView(
              imagePath: ImageConstant.imgIWhiteA700,
              width: 14,
              height: 20,
            ),
            SizedBox(width: 10),
          ],
          Text(
            text,
            style: TextStyleHelper.body14Poppins.copyWith(
                color:
                    isSelected ? appTheme.whiteCustom : appTheme.blue_gray_800),
          ),
        ],
      ),
    );
  }

  Widget _buildMainContent(BuildContext context) {
    // Modified: Added context parameter
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 16),
          _buildSectionHeader(),
          SizedBox(height: 16),
          _buildCropsList(context), // Modified: Added context parameter
          SizedBox(height: 72),
        ],
      ),
    );
  }

  Widget _buildSectionHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Available Crops',
          style: TextStyleHelper.title18SemiBoldPoppins,
        ),
        Text(
          '24 results found',
          style: TextStyleHelper.body14RegularPoppins,
        ),
      ],
    );
  }

  Widget _buildCropsList(BuildContext context) {
    // Modified: Added context parameter
    return Column(
      children: List.generate(
        cropsList.length,
        (index) => Padding(
          padding: EdgeInsets.only(bottom: 16),
          child: CropItemWidget(
            crop: cropsList[index],
            onTap: () {
              Navigator.of(context).pushNamed(AppRoutes.vegetableDetailScreen);
            },
            onBookmarkTap: () {},
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavigation() {
    return CustomBottomBar(
      bottomBarItemList: [
        // Modified: Removed custom class definitions, assuming these are from custom_bottom_bar.dart
        // The errors suggest CustomBottomBarItem is defined in custom_bottom_bar.dart
      ],
      selectedIndex: 0,
      onChanged: (index) {},
      centerWidget: CustomImageView(
        imagePath: ImageConstant.imgPlusCircle,
        height: 48,
        width: 48,
      ),
    );
  }
}

class CropModel {
  String? image;
  String? title;
  String? farmerName;
  String? location;
  String? distance;
  String? price;
  String? updatedTime;
  String? category;
  int? categoryColor;
  int? categoryTextColor;
  bool? isBookmarked;
  bool? hasDiscount;
  String? discountText;

  CropModel({
    this.image,
    this.title,
    this.farmerName,
    this.location,
    this.distance,
    this.price,
    this.updatedTime,
    this.category,
    this.categoryColor,
    this.categoryTextColor,
    this.isBookmarked,
    this.hasDiscount,
    this.discountText,
  });
}
