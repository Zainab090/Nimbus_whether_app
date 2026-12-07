import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:nimbus_whether_app/controller/bottom_nav_controller.dart';
import 'package:nimbus_whether_app/view/screens/main_screens/bottom_nav_screens/explore_screen.dart';
import 'package:nimbus_whether_app/view/screens/main_screens/bottom_nav_screens/favourites_screen.dart';
import 'package:nimbus_whether_app/view/screens/main_screens/bottom_nav_screens/profile_screen.dart';

import '../../../utils/app_assets.dart';
import '../../../utils/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BottomNavHome extends StatelessWidget {
  BottomNavHome({super.key});

  // int _selectedIndex = 0;
  final bottomNavController = Get.put(BottomNavController());

  // getter: har build par naye screen objects banta hai, isliye setState par Home refresh hota hai
  Widget _buildNavItem({
    required String icon,
    required String label,
    required int index,
  }) {
    final bool isSelected = bottomNavController.selectedIndex.value == index;

    return Expanded(
      child: InkWell(
        onTap: () => bottomNavController.onItemTapped(index),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              icon,
              width: 25.w,
              height: 25.h,
              colorFilter: ColorFilter.mode(
                isSelected ? AppColors.BrightBlue : Colors.blueGrey.shade600,
                BlendMode.srcIn,
              ),
            ),
            SizedBox(height: 5.h),
            Text(
              label,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                color: isSelected
                    ? AppColors.BrightBlue
                    : Colors.blueGrey.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        body: bottomNavController.listOfScreens[bottomNavController
            .selectedIndex.value],
        bottomNavigationBar: SafeArea(
          top: false,
          child: Container(
            height: 76.h,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(
                top: BorderSide(color: Colors.grey.shade300, width: 0.8),
              ),
            ),
            child: Row(
              children: [
                _buildNavItem(
                    icon: AppAssets.compassIcon, label: 'Explore', index: 0),
                _buildNavItem(
                  icon: AppAssets.heartIcon,
                  label: 'Favourites',
                  index: 1,
                ),
                // Expanded(
                //   child: Center(
                //     child: SizedBox(
                //       width: 58.w,
                //       height: 58.h,
                //       child: FloatingActionButton(
                //         heroTag: 'addExpenseFab',
                //         // onPressed: _openAddExpense,
                //         backgroundColor: AppColors.greenColor,
                //         foregroundColor: Colors.white,
                //         elevation: 2,
                //         shape: CircleBorder(),
                //         child: Icon(Icons.add, size: 34.sp),
                //       ),
                //     ),
                //   ),
                // ),
                _buildNavItem(
                  icon: AppAssets.userIcon,
                  label: 'Profile',
                  index: 2,
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}