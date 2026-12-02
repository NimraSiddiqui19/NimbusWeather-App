import 'dart:convert';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:nimbus_weather_app/services/api_services/api_endpoints.dart';
import 'package:nimbus_weather_app/services/api_services/api_services.dart';
import 'package:nimbus_weather_app/services/local_storage/local_storage.dart';
import 'package:nimbus_weather_app/views/bottom_nav_home.dart';

import '../services/local_storage/local_storage_keys.dart';

class AuthControllerNew extends GetxController {
  // made for handling loading state in the app
  RxBool isLoading = false.obs;
  RxBool isRegisterLoading = false.obs;
  RxList sampleList = [].obs;

  // made for login to user
  Future<void> login(String email, String password) async {
    try {
      isLoading.value = true;
      var responseFromAPI = await ApiServices().postMethod(
        ApiEndpoints.loginUrl,
        {"email": email, "password": password},

      );

      String extractedAccessToken = jsonDecode(responseFromAPI)["token"];
      LocalStorage.saveData(key: LocalStorageKeys.accessToken, dataToSave: extractedAccessToken);
      print("Extracted Access Token--> $extractedAccessToken");
      Get.snackbar("Success", "User Logged In successfully!!");
      Get.offAll(() => BottomNavHomeScreen());
      isLoading.value = false;
      print("Response From API $responseFromAPI");
    } catch (e) {
      isLoading.value = false;
      Get.snackbar("Error", e.toString());
    }
  }

  // made for login to user
  Future<void> signup(String name, String email, String password) async {
    try {
      isRegisterLoading.value = true;
      var responseFromAPI = await ApiServices().postMethod(
        ApiEndpoints.registerUrl,
        {"name": name, "email": email, "password": password},
      );
      String extractedAccessToken = jsonDecode(responseFromAPI)["token"];
      LocalStorage.saveData(key: LocalStorageKeys.accessToken, dataToSave: extractedAccessToken);
      print("Extracted Access Token--> $extractedAccessToken");
      Get.snackbar("Success", "User Registered successfully!!");
      Get.offAll(() => BottomNavHomeScreen());

      isRegisterLoading.value = false;
      print("Response From API $responseFromAPI");
    } catch (e) {
      isRegisterLoading.value = false;
      Get.snackbar("Error", e.toString());
    }
  }
}
