import 'package:get/get.dart';

import '../view/screens/main_screens/bottom_nav_screens/explore_screen.dart';
import '../view/screens/main_screens/bottom_nav_screens/favourites_screen.dart';
import '../view/screens/main_screens/favourites_edit_screen.dart';
import '../view/screens/main_screens/bottom_nav_screens/profile_screen.dart';

class BottomNavController extends GetxController{

  RxInt selectedIndex=0.obs;

  void onItemTapped(int index) {
    // setState(() {
      selectedIndex.value = index;
    // });
  }
  List get listOfScreens => [
    ExploreScreen(),
    FavouritesEditScreen(),
    ProfileScreen()
  ];


}