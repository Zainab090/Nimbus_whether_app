import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nimbus_whether_app/services/local_storage/local_storage.dart';
import 'package:nimbus_whether_app/view/screens/main_screens/bottom_nav_home.dart';

import '../../../services/local_storage/local_storage_keys.dart';
import '../../../utils/app_colors.dart';
import '../auth/login_screen.dart';

class SplashView extends StatefulWidget {
  const SplashView({Key? key}) : super(key: key);

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView>
    with SingleTickerProviderStateMixin {

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 6),
  )..repeat();

  Timer? _timer;

  @override
  void initState() {
    super.initState();

    // Automatically navigate to LoginView after 2.5 seconds
    // String accessToken = GetStorage().read(LocalStorageKeys.accessToken)?? "";
    String accessToken=LocalStorage.getData(key: LocalStorageKeys.accessToken);
    _timer = Timer(
      const Duration(milliseconds: 2500),() {
        if(accessToken=="") {
          Get.offAll(() =>LoginScreen());
        }else{
          Get.offAll(()=>BottomNavHome());
        }

    }
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.NavyBlue,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children:  [
              Text(
                'Nimbus',
                style: TextStyle(
                  fontFamily: GoogleFonts.sora().fontFamily,
                  color: AppColors.PureWhite,
                  fontSize: 48,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -1.5,
                ),
              ),
              SizedBox(height: 8),

              Text(
                'Weather & city guide',
                style: TextStyle(
                  fontFamily: GoogleFonts.dmSans().fontFamily,
                  color: AppColors.grey,
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 36),

              Text(
                'Checking your session...',
                style: TextStyle(
                  color: AppColors.grey,
                  fontFamily: GoogleFonts.dmMono().fontFamily,
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}