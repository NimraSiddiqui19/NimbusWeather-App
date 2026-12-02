import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:nimbus_weather_app/controllers/bottom_nav_controller.dart';
import 'package:nimbus_weather_app/theme/app_colors.dart';
import 'package:nimbus_weather_app/utils/app_assets.dart';
import 'package:get/get.dart';


class BottomNavHomeScreen extends StatelessWidget {
   BottomNavHomeScreen({super.key});

  final bottomNavController = Get.put(BottomNavController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        body: bottomNavController.listOfScreens[bottomNavController
            .selectedIndex.value],
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: AppColors.pureWhite,
          items: <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                AppAssets.exploreIcon,
                color: bottomNavController.selectedIndex.value == 0
                    ? AppColors.primary
                    : AppColors.color8A98B8,
              ),
              label: 'Explore',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                AppAssets.favIcon,
                color: bottomNavController.selectedIndex.value == 1
                    ? AppColors.primary
                    : AppColors.color8A98B8,
              ),
              label: 'Favorite',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                AppAssets.profileIcon,
                color: bottomNavController.selectedIndex.value == 2
                    ? AppColors.primary
                    : AppColors.color8A98B8,
              ),
              label: 'Profile',
            ),
          ],
          currentIndex: bottomNavController.selectedIndex.value,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: AppColors.color8A98B8,
          onTap: bottomNavController.onItemTapped,
        ),
      );
    });
  }
}
