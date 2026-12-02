import 'package:get/get.dart';
import 'package:nimbus_weather_app/models/city_details_model.dart';
import 'package:nimbus_weather_app/models/city_forecast_model.dart';
import 'package:nimbus_weather_app/models/city_places_model.dart';
import 'package:nimbus_weather_app/models/city_weather_model.dart';
import 'package:nimbus_weather_app/services/api_services/api_endpoints.dart';
import 'package:nimbus_weather_app/services/api_services/api_services.dart';

class CityDetailsController extends GetxController {
  CityDetailsController({required this.cityName});

  final String cityName;

  late final String citySlug = cityName.trim().toLowerCase().replaceAll(
    RegExp(r'\s+'),
    '-',
  );

  @override
  void onInit() {
    super.onInit();
    loadCityDetails();
    loadCityWeather();
    loadCityForecast(5);
    loadCityPlaces();
  }

  // loading flags
  RxBool isLoadingDetails = false.obs;
  RxBool isLoadingWeather = false.obs;
  RxBool isLoadingForecast = false.obs;
  RxBool isLoadingPlaces = false.obs;
  RxBool isLoadingFav = false.obs;

  // data
  Rx<CityDetails?> cityDetails = Rx<CityDetails?>(null);
  Rx<CityWeather?> cityWeather = Rx<CityWeather?>(null);
  RxList<ForecastDay> forecastList = <ForecastDay>[].obs;
  RxList<Place> placesList = <Place>[].obs;

  RxBool isFavorite = false.obs;

  // made for getting the city details (/cities/{citySlug})
  dynamic getCityDetails() => loadCityDetails();

  Future<void> loadCityDetails() async {
    try {
      isLoadingDetails.value = true;
      var responseFromAPI = await ApiServices().getMethod(
        ApiEndpoints.getCityDetailsUrl(citySlug),
      );
      CityDetailsModel responseModel = cityDetailsModelFromJson(
        responseFromAPI,
      );
      cityDetails.value = responseModel.data;
      isLoadingDetails.value = false;
    } catch (e) {
      isLoadingDetails.value = false;
      Get.snackbar("Error", e.toString());
    }
  }

  // made for getting the city weather (/cities/{citySlug}/weather)
  dynamic getCityWeather() => loadCityWeather();

  Future<void> loadCityWeather() async {
    try {
      isLoadingWeather.value = true;
      var responseFromAPI = await ApiServices().getMethod(
        ApiEndpoints.getCityWeatherUrl(citySlug),
      );
      CityWeatherModel responseModel = cityWeatherModelFromJson(
        responseFromAPI,
      );
      cityWeather.value = responseModel.data;
      isLoadingWeather.value = false;
    } catch (e) {
      isLoadingWeather.value = false;
      Get.snackbar("Error", e.toString());
    }
  }

  // made for getting the city forecast (/cities/{citySlug}/forecast?days=)
  dynamic getCityForecast(int days) => loadCityForecast(days);

  Future<void> loadCityForecast(int days) async {
    try {
      isLoadingForecast.value = true;
      var responseFromAPI = await ApiServices().getMethod(
        ApiEndpoints.getCityForecastUrl(citySlug, days),
      );
      CityForecastModel responseModel = cityForecastModelFromJson(
        responseFromAPI,
      );
      forecastList.value = responseModel.data ?? [];
      isLoadingForecast.value = false;
    } catch (e) {
      isLoadingForecast.value = false;
      Get.snackbar("Error", e.toString());
    }
  }

  // made for getting the city places (/cities/{citySlug}/places)
  dynamic getCityPlaces() => loadCityPlaces();

  Future<void> loadCityPlaces() async {
    try {
      isLoadingPlaces.value = true;
      var responseFromAPI = await ApiServices().getMethod(
        ApiEndpoints.getCityPlacesUrl(citySlug),
      );
      CityPlacesModel responseModel = cityPlacesModelFromJson(
        responseFromAPI,
      );
      placesList.value = responseModel.data ?? [];
      isLoadingPlaces.value = false;
    } catch (e) {
      isLoadingPlaces.value = false;
      Get.snackbar("Error", e.toString());
    }
  }

  Future<void> addToFav( String notes) async {
    try {
      isLoadingFav.value = true;
      var responseFromAPI = await ApiServices().postMethod(
        ApiEndpoints.favEndpoint,
        {
          "cityId": citySlug,
          "note": notes
        },
        isAccessToken: true,
      );
      isLoadingFav.value = false;
      print("Response From API $responseFromAPI");
    } catch (e) {
      isLoadingFav.value = false;
      Get.snackbar("Error", e.toString());
    }
  }


  // function made to add the city to fav
  void toggleFavorite() {
    isFavorite.value = !isFavorite.value;
    if(isFavorite.value){
      addToFav( "sample notes");
    }
  }
}
