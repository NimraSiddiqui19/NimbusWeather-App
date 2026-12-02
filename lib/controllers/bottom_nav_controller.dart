import 'package:get/get.dart';
import 'package:nimbus_weather_app/views/bottom_nav_screens/explore_screen.dart';
import 'package:nimbus_weather_app/views/bottom_nav_screens/favorites_screen.dart';
import 'package:nimbus_weather_app/views/bottom_nav_screens/profile_screen.dart';

class BottomNavController extends GetxController{

  RxInt selectedIndex = 0.obs;

  void onItemTapped(int index) {
      selectedIndex.value = index;
  }

  List get listOfScreens => [
    ExploreScreen(),
    FavoritesScreen(),
    ProfileScreen(),
  ];

}