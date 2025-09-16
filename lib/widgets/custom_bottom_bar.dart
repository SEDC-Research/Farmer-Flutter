import 'package:flutter/material.dart';

import '../core/app_export.dart';
import './custom_image_view.dart';

/**
 * CustomBottomBar - A reusable bottom navigation bar component with support for icons, labels, and a central floating action button
 * 
 * @param bottomBarItemList - List of bottom bar items with their properties
 * @param onChanged - Callback function triggered when a bottom bar item is tapped
 * @param selectedIndex - Current selected index of the bottom bar (default: 0)
 * @param centerWidget - Optional widget to display in the center (like FAB)
 * @param backgroundColor - Background color of the bottom bar
 * @param selectedColor - Color for selected item
 * @param unselectedColor - Color for unselected items
 */
class CustomBottomBar extends StatelessWidget {
  CustomBottomBar({
    Key? key,
    required this.bottomBarItemList,
    required this.onChanged,
    this.selectedIndex,
    this.centerWidget,
    this.backgroundColor,
    this.selectedColor,
    this.unselectedColor,
  }) : super(key: key);

  /// List of bottom bar items with their properties
  final List<CustomBottomBarItem> bottomBarItemList;

  /// Current selected index of the bottom bar
  final int? selectedIndex;

  /// Callback function triggered when a bottom bar item is tapped
  final Function(int) onChanged;

  /// Optional widget to display in the center
  final Widget? centerWidget;

  /// Background color of the bottom bar
  final Color? backgroundColor;

  /// Color for selected item
  final Color? selectedColor;

  /// Color for unselected items
  final Color? unselectedColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 88.h,
      decoration: BoxDecoration(
        color: backgroundColor ?? appTheme.whiteCustom,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 8.h,
          vertical: 20.h,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: _buildBottomBarItems(),
        ),
      ),
    );
  }

  List<Widget> _buildBottomBarItems() {
    List<Widget> items = [];
    int currentSelectedIndex = selectedIndex ?? 0;

    for (int index = 0; index < bottomBarItemList.length; index++) {
      final item = bottomBarItemList[index];
      final isSelected = currentSelectedIndex == index;

      // Add center widget if we're at the middle position and centerWidget is provided
      if (index == bottomBarItemList.length ~/ 2 && centerWidget != null) {
        items.add(_buildBottomBarItem(item, isSelected, index));
        items.add(SizedBox(width: 26.h));
        items.add(centerWidget!);
        items.add(SizedBox(width: 26.h));
      } else {
        items.add(_buildBottomBarItem(item, isSelected, index));
        if (index < bottomBarItemList.length - 1) {
          // Add spacing between items, considering center widget
          if (index == (bottomBarItemList.length ~/ 2) - 1 &&
              centerWidget != null) {
            // Space before center widget is handled above
          } else if (index == (bottomBarItemList.length ~/ 2) &&
              centerWidget != null) {
            // Space after center widget is handled above
          } else {
            items.add(SizedBox(width: _getItemSpacing(index)));
          }
        }
      }
    }

    return items;
  }

  Widget _buildBottomBarItem(
      CustomBottomBarItem item, bool isSelected, int index) {
    Color itemColor = isSelected
        ? (selectedColor ?? Color(0xFF22c55e))
        : (unselectedColor ?? Color(0xFF6b7280));

    return Expanded(
      child: InkWell(
        onTap: () => onChanged(index),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomImageView(
              imagePath: isSelected ? item.activeIcon ?? item.icon : item.icon,
              height: 28.h,
              width: _getIconWidth(index),
              color: itemColor,
            ),
            SizedBox(height: 4.h),
            Text(
              item.title,
              style: TextStyleHelper.instance.body12Montserrat
                  .copyWith(color: itemColor),
            ),
          ],
        ),
      ),
    );
  }

  double _getItemSpacing(int index) {
    // Custom spacing based on the original design
    switch (index) {
      case 0:
        return 34.h; // Between Home and Search
      case 1:
        return 38.h; // Between Search and center space
      case 2:
        return 26.h; // Between center space and Favorites
      default:
        return 36.h; // Between Favorites and Profile
    }
  }

  double _getIconWidth(int index) {
    // Custom icon widths based on the original design
    switch (index) {
      case 0:
        return 20.h; // Home icon
      case 1:
        return 18.h; // Search icon
      case 2:
        return 18.h; // Favorites icon
      case 3:
        return 14.h; // Profile icon
      default:
        return 20.h;
    }
  }
}

/// Item data model for custom bottom bar
class CustomBottomBarItem {
  CustomBottomBarItem({
    required this.icon,
    this.activeIcon,
    required this.title,
    required this.routeName,
  });

  /// Path to the icon
  final String icon;

  /// Path to the active state icon (optional)
  final String? activeIcon;

  /// Title text shown below the icon
  final String title;

  /// Route name for navigation
  final String routeName;
}
