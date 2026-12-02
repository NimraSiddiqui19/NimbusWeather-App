import 'package:nimbus_weather_app/services/local_storage/local_storage.dart';
import 'package:nimbus_weather_app/services/local_storage/local_storage_keys.dart';

class ApiHeaders {

  static Map<String, String> headerWithContentTypeJsonOnly() {
    return {"Content-Type": "application/json"};
  }

 static Map<String, String> headerWithTokenAndContentTypeJson() {
    return {
      "Content-Type": "application/json",
      "Authorization":
          "Bearer ${LocalStorage.getData(key: LocalStorageKeys.accessToken)}",
    };
  }
}
