import 'package:get/get.dart';
import 'package:nimbus_weather_app/models/get_fav_model.dart';
import 'package:nimbus_weather_app/services/api_services/api_endpoints.dart';
import 'package:nimbus_weather_app/services/api_services/api_services.dart';

class FavoriteController extends GetxController {
  @override
  void onInit() {
    // 1. Always call super.onInit() first
    super.onInit();
    getFavorites();
  }

  RxBool isLoading = false.obs;
  RxList<Favorites> listOfFav = <Favorites>[].obs;
  GetFavModel getFavModel = GetFavModel();

  Future<void> getFavorites() async {
    try {
      isLoading.value = true;
      var responseFromAPI = await ApiServices().getMethod(
        ApiEndpoints.favEndpoint,
        isAccessToken: true,
      );
      getFavModel = getFavModelFromJson(responseFromAPI);
      for (var element in getFavModel.data!) {
        listOfFav.add(element);
      }
      print("List of Fav Length --> ${listOfFav.length}");

      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      Get.snackbar("Error", e.toString());
    }
  }
}
