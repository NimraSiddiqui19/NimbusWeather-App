import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nimbus_weather_app/models/get_cities_model.dart';
import 'package:nimbus_weather_app/models/get_regions_model.dart';
import 'package:nimbus_weather_app/services/api_services/api_endpoints.dart';
import 'package:nimbus_weather_app/services/api_services/api_services.dart';

class ExploreController extends GetxController {
  @override
  void onInit() {
    // 1. Always call super.onInit() first
    super.onInit();
    getCities(1, 4);
    getRegions();
  }

  RxBool isLoading = false.obs;

  GetCitiesModel responseModel = GetCitiesModel();
  RxList<Cities> listOfCities = <Cities>[].obs;
  RxList<Cities> listOfSearchedCities = <Cities>[].obs;
  RxList<Cities> listOfFilteredCities = <Cities>[].obs;
  RxList<Region> listOfRegions = <Region>[
    Region(name: "All",isSelected: true)
  ].obs;
  Meta searchedMetaData = Meta();
  Meta filterMetaData = Meta();
  RxString selectedRegion = "All".obs;
  Rx<TextEditingController> searchController = TextEditingController().obs;

  // made for getting the cities with page and limit
  Future<void> getCities(int page, int limit) async {
    try {
      isLoading.value = true;
      var responseFromAPI = await ApiServices().getMethod(
        ApiEndpoints.getCitiesUrl(page, limit),
      );
      responseModel = getCitiesModelFromJson(responseFromAPI);
      // listOfCities.add(responseModel.data);
      // listOfCities = responseModel.data??[];
      for (var element in responseModel.data!) {
        listOfCities.add(element);
      }
      print("Resp Model--> ${responseModel.data?.length}");

      isLoading.value = false;
      print("Response From API $responseFromAPI");
    } catch (e) {
      isLoading.value = false;
      Get.snackbar("Error", e.toString());
    }
  }

  Future<void> getSearchedCities() async {
    try {
      isLoading.value = true;
      var responseFromAPI = await ApiServices().getMethod(
        ApiEndpoints.getSearchedCitiesUrl(searchController.value.text),
      );
      GetCitiesModel respVar = getCitiesModelFromJson(responseFromAPI);
      searchedMetaData = respVar.meta!;
      listOfSearchedCities.clear();
      for (var element in respVar.data!) {
        listOfSearchedCities.add(element);
      }
      print("Seached Cities--> ${listOfSearchedCities.length}");
      isLoading.value = false;
      print("Response From API $responseFromAPI");
      print("Response From API $responseFromAPI");
    } catch (e) {
      isLoading.value = false;
      Get.snackbar("Error", e.toString());
    }
  }

  Future<void> getRegions() async {
    try {
      isLoading.value = true;
      var responseFromAPI = await ApiServices().getMethod(
        ApiEndpoints.getRegions,
      );
      GetRegions responseVar = getRegionsFromJson(responseFromAPI);
      // listOfRegions.value = responseVar.data!;
      responseVar.data!.forEach(((element) => listOfRegions.add(element)));

      // GetCitiesModel respVar =  getCitiesModelFromJson(responseFromAPI);
      // searchedMetaData = respVar.meta!;
      // listOfSearchedCities.clear();
      // for (var element in respVar.data!) {
      //   listOfSearchedCities.add(element);
      // }
      print("Region List--> ${listOfRegions.length}");
      isLoading.value = false;
      print("Response From API $responseFromAPI");
    } catch (e) {
      isLoading.value = false;
      Get.snackbar("Error", e.toString());
    }
  }

  Future<void> getFilteredCities() async {
    try {
      isLoading.value = true;
      var responseFromAPI = await ApiServices().getMethod(
        ApiEndpoints.getFilteredCitiesUrl(selectedRegion.value),
      );
      GetCitiesModel respVar = getCitiesModelFromJson(responseFromAPI);
      filterMetaData = respVar.meta!;
      listOfFilteredCities.clear();
      for (var element in respVar.data!) {
        listOfFilteredCities.add(element);
      }
      print("Seached Cities--> ${listOfFilteredCities.length}");
      // GetCitiesModel respVar = getCitiesModelFromJson(responseFromAPI);
      // searchedMetaData = respVar.meta!;
      // listOfSearchedCities.clear();
      // for (var element in respVar.data!) {
      //   listOfSearchedCities.add(element);
      // }
      // print("Seached Cities--> ${listOfSearchedCities.length}");
      isLoading.value = false;
      print("Response From API $responseFromAPI");
    } catch (e) {
      isLoading.value = false;
      Get.snackbar("Error", e.toString());
    }
  }

}
