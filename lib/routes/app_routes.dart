import 'package:flutter/material.dart';
import '../presentation/crop_search_results_screen/crop_search_results_screen.dart';
import '../presentation/vegetable_detail_screen/vegetable_detail_screen.dart';

class AppRoutes {
  static const String cropSearchResultsScreen = '/crop_search_results_screen';
  static const String cropSearchResultsScreenInitialPage =
      '/crop_search_results_screen_initial_page';
  static const String vegetableDetailScreen = '/vegetable_detail_screen';

  static const String initialRoute = '/';

  static Map<String, WidgetBuilder> get routes => {
        cropSearchResultsScreen: (context) => CropSearchResultsScreen(),
        vegetableDetailScreen: (context) => VegetableDetailScreen(),
        initialRoute: (context) => CropSearchResultsScreen(),
      };
}
