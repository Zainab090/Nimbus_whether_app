import 'dart:convert';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:nimbus_whether_app/services/api_services/api_endpoints.dart';
import 'package:nimbus_whether_app/services/local_storage/local_storage.dart';
import 'package:nimbus_whether_app/services/local_storage/local_storage_keys.dart';
import 'package:nimbus_whether_app/view/screens/main_screens/bottom_nav_home.dart';

import '../services/api_services/api_services.dart';

class AuthController extends GetxController{
   Rx isLoading = false.obs;
   Rx isloadingsignup=false.obs;
   static String? validateEmail(String value)=>
       RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value.trim())?null:"Enter a valid email";
   login(String email,String password)async {
    try {
      isLoading.value = true;
      var responseFormAPI = await ApiServices().postMethod(
          ApiEndpoints.loginUrl,
          {
            "email": email,
            "password": password
          }
      );
      String extractedAccessToken=jsonDecode(responseFormAPI)['token'];
      // GetStorage().write(LocalStorageKeys.accessToken,extractedAccessToken);
      LocalStorage.saveData(key: LocalStorageKeys.accessToken, dataToSave: extractedAccessToken);
      print("Extracted access token------------------------->${extractedAccessToken}");
      Get.snackbar("Success", "User Logged In succesfully!!");
      Get.offAll(()=>BottomNavHome());
      isLoading.value=false;
      print("Response From API"+responseFormAPI.toString());

    } catch (e) {
      isLoading.value = false;
      Get.snackbar("Error", e.toString());
    }
  }
   signup(String name,String email,String password)async {
     try {
       isloadingsignup.value = true;
       var responseFormAPI = await ApiServices().postMethod(
           ApiEndpoints.signupUrl,
           {
             "name":name,
             "email": email,
             "password": password
           }
       );
       Get.snackbar("Success", "User account created succesfully!!");
       isloadingsignup.value=false;
       print("Response From API"+responseFormAPI.toString());

     } catch (e) {
       isloadingsignup.value = false;
       Get.snackbar("Error", e.toString());

     }
   }

}