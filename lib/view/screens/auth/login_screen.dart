import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:nimbus_whether_app/controller/auth_controller.dart';
import 'package:nimbus_whether_app/view/screens/auth/sign_up_screen.dart';

import '../../../utils/app_assets.dart';
import '../../../utils/app_colors.dart';
import '../../components/custom_buttons.dart';
import '../../components/custom_text_fields.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey=GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  void _submit(){
    if(!_formKey.currentState!.validate()) return;
    loginController.login(emailController.text,passwordController.text);
  }
  bool isPasswordHidden = true;

  onEyeTapped() {
    isPasswordHidden = !isPasswordHidden;
    setState(() {});
  }

  var loginController = Get.put(AuthController());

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
                        child: SvgPicture.asset(AppAssets.sunIcon),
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
                    "Welcome back",
                    style: TextStyle(
                        fontSize: 26.sp, fontWeight: FontWeight.w600),
                  ),
                  Text(
                    "Log in to see whether for the cities you care",
                    style: TextStyle(color: AppColors.grey, fontSize: 15.sp),
                  ),
                ],
              ),
              Form(
                key: _formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 5.h,
                  children: [
                    // Email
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
                      validator: (v) => AuthController.validateEmail(v ?? ''),
                    ),

                    SizedBox(height: 15.h),

                    // Password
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
                      validator: (v) => (v ?? '').isEmpty
                          ? 'Enter your Password.'
                          : null,
                    ),
                  ],
                ),
              ),
              Center(

                child: Container(
                  padding: EdgeInsets.all(15),

                  decoration: BoxDecoration(
                      color: AppColors.creamYellow
                  ),
                  child:
                  Text("Demo account: demo@nimbus.app /demo1234",
                    style: TextStyle(color: AppColors.midOrange),),
                ),
              ),
              Obx(() {
                return Column(
                  children: [
                    loginController.isLoading.value ?
                    Center(child: CircularProgressIndicator()) :
                    Center(
                      child: CustomButtons(
                        buttonTextColor: AppColors.PureWhite,
                        buttonColor: AppColors.BrightBlue,
                        buttonText: "Login",
                        onButtonTap: () {
                          _submit();
                          // loginController.login(
                          //     emailController.text, passwordController.text);
                        },
                        // onButtonTap: () {
                        //   Navigator.push(
                        //     context,
                        //     MaterialPageRoute(
                        //       builder: (context) => LoginScreen(),
                        //     ),
                        //   );
                        // },
                      ),
                    ),
                  ],
                );
              }),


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
                                builder: (context) => const SignUpScreen(),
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
