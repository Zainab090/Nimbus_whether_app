import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../controller/auth_controller.dart';
import '../../../utils/app_assets.dart';
import '../../../utils/app_colors.dart';
import '../../components/custom_buttons.dart';
import '../../components/custom_text_fields.dart';
import 'login_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  TextEditingController nameController = TextEditingController();

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  var signupController = Get.put(AuthController());


  bool isPasswordHidden = true;

  onEyeTapped() {
    isPasswordHidden = !isPasswordHidden;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 20.h,
                    children: [
                      Container(
                        padding: EdgeInsets.all(15.r),
                        decoration: BoxDecoration(
                          color: AppColors.BrightBlue,
                          borderRadius: BorderRadius.circular(15.r),
                        ),
                        child: SvgPicture.asset(AppAssets.sunIcon,),
                      ),
                    ],
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 5.h,
                children: [
                  Text(
                    "Create an Account",
                    style: TextStyle(
                        fontSize: 26.sp, fontWeight: FontWeight.w600),
                  ),
                  Text(
                    "Save to see cities and notes ,and sync them on every device",
                    style: TextStyle(color: AppColors.grey, fontSize: 15.sp),
                  ),
                ],
              ),
              // Center(
              //   child: Container(
              //     padding: EdgeInsets.all(15),
              //     decoration: BoxDecoration(
              //         color:AppColors.lightRed
              //     ),
              //     child:
              //     Text("Demo account: demo@nimbus.app /demo1234",style: TextStyle(color: AppColors.BrightRed),),
              //   ),
              // ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 5.h,
                children: [
                  Text(
                    "Full name",
                    style: TextStyle(
                      color: AppColors.grey,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  CustomTextField(
                    hintText: "Enter your full name",
                    textFieldController: nameController,
                  ),
                ],
              ),


              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 5.h,
                children: [
                  Text(
                    "Email",
                    style: TextStyle(
                      color: AppColors.grey,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  CustomTextField(
                    hintText: "Enter your email",
                    textFieldController: emailController,
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 5.h,
                children: [
                  Text(
                    "Password",
                    style: TextStyle(
                      color: AppColors.grey,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  CustomTextField(
                    hintText: "Enter your password",
                    suffixIcon: isPasswordHidden
                        ? Icons.visibility_off
                        : Icons.remove_red_eye,
                    onSuffixTap: () {
                      onEyeTapped();
                    },
                    isObscure: isPasswordHidden,
                    textFieldController: passwordController,
                  ),
                ],
              ),
              // Align(
              //   alignment: AlignmentGeometry.centerEnd,
              //   child: Text(
              //     "Forgot Password?",
              //     style: TextStyle(
              //       color: AppColors.,
              //       fontSize: 13.sp,
              //       fontWeight: FontWeight.w600,
              //     ),
              //   ),
              // ),

              // 1. Fixed Email Login Button
              Obx(() {
                return Column(
                  children: [
                    signupController.isloadingsignup.value ?
                    Center(child: CircularProgressIndicator()) :
                    Center(
                      child: CustomButtons(
                        buttonTextColor: AppColors.PureWhite,
                        buttonColor: AppColors.BrightBlue,
                        buttonText: "SignUp",
                        onButtonTap:(){ signupController.signup(
                          nameController.text,
                          emailController.text, passwordController.text,
                        );},

                        // onButtonTap: () {
                        //   Get.to(() => LoginScreen());
                        // },

                      ),
                    ),
                  ],
                );
              }),

              // Row(
              //   children: [
              //     Expanded(
              //       child: Divider(
              //         indent: 12.w,
              //         endIndent: 12.w,
              //         color: AppColors.greyColor,
              //       ),
              //     ),
              //     Text("or"),
              //     Expanded(
              //       child: Divider(
              //         indent: 12.w,
              //         endIndent: 12.w,
              //         color: AppColors.greyColor,
              //       ),
              //     ),
              //   ],
              // ),

              // 2. Fixed Google Login Button
              // Center(
              //   child: CustomButtons(
              //     buttonTextColor: AppColors.blackColor,
              //     buttonColor: AppColors.pureWhiteColor,
              //     buttonText: "Continue with google",
              //   ),
              // ),

              Center(
                child: RichText(
                  text: TextSpan(
                    text: "New to Nimbus ?",
                    style: TextStyle(color: AppColors.grey, fontSize: 18.sp),
                    children: [
                      TextSpan(
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const LoginScreen(),
                              ),
                            );
                          },
                        text: ' Create an account',
                        style: TextStyle(
                          color: AppColors.BrightBlue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
