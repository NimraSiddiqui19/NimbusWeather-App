import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:nimbus_weather_app/services/api_services/api_endpoints.dart';
import 'package:nimbus_weather_app/services/api_services/api_headers.dart';
import 'package:nimbus_weather_app/services/local_storage/local_storage.dart';
import 'package:nimbus_weather_app/services/local_storage/local_storage_keys.dart';
import 'package:nimbus_weather_app/views/login_view.dart';

class ApiServices {
  // get method for api services
  Future<dynamic> getMethod(String completeUrl, {bool? isAccessToken}) async {
    http.Response response = await http.get(
      Uri.parse(completeUrl),
      headers: (isAccessToken ?? false)
          ? {
              "Authorization":
                  "Bearer ${LocalStorage.getData(key: LocalStorageKeys.accessToken)}",
            }
          : null,
    );
    print("Complete URL---> $completeUrl");
    return returnResponse(response);
  }

  // post method for api services
  Future<dynamic> postMethod(
    String completeUrl,
    Map<String, dynamic> apiBody, {
    bool? isAccessToken,
  }) async {
    var headerForAPI = (isAccessToken ?? false)
        ? ApiHeaders.headerWithTokenAndContentTypeJson()
        : ApiHeaders.headerWithContentTypeJsonOnly();
    http.Response response = await http.post(
      Uri.parse(completeUrl),
      body: jsonEncode(apiBody),
      headers: headerForAPI,
    );
    print("Complete URL---> $completeUrl");
    print("API Header---> $headerForAPI");
    print("API Sent Body---> $apiBody");
    print("Complete Response---> ${jsonDecode(response.body)})");

    return returnResponse(response);
  }


  Future<dynamic> patchMethod(
      String completeUrl,
      Map<String, dynamic> apiBody, {
        bool? isAccessToken,
      }) async {
    var headerForAPI = (isAccessToken ?? false)
        ? ApiHeaders.headerWithTokenAndContentTypeJson()
        : ApiHeaders.headerWithContentTypeJsonOnly();
    http.Response response = await http.patch(
      Uri.parse(completeUrl),
      body: jsonEncode(apiBody),
      headers: headerForAPI,
    );
    print("Complete URL---> $completeUrl");
    print("API Header---> $headerForAPI");
    print("API Sent Body---> $apiBody");
    print("Complete Response---> ${jsonDecode(response.body)})");

    return returnResponse(response);
  }
  Future<dynamic> deleteMethod(
      String completeUrl,
      Map<String, dynamic> apiBody, {
        bool? isAccessToken,
      }) async {
    var headerForAPI = (isAccessToken ?? false)
        ? ApiHeaders.headerWithTokenAndContentTypeJson()
        : ApiHeaders.headerWithContentTypeJsonOnly();
    http.Response response = await http.delete(
      Uri.parse(completeUrl),
      body: jsonEncode(apiBody),
      headers: headerForAPI,
    );
    print("Complete URL---> $completeUrl");
    print("API Header---> $headerForAPI");
    print("API Sent Body---> $apiBody");
    print("Complete Response---> ${jsonDecode(response.body)})");

    return returnResponse(response);
  }
}

// made for returning the response
String returnResponse(http.Response response) {
  switch (response.statusCode) {
    case 200:
      return response.body;
    case 201:
      return response.body;
    case 400:
      throw Exception("Bad request");
    // return Get.snackbar("Error", "Bad Request");
    case 401:
      Get.offAll(LoginView());
      LocalStorage.deleteData(key: LocalStorageKeys.accessToken);
      throw Exception("Unauthorized");
    // throw Get.snackbar("Error", "Unauthorized");
    case 403:
      throw Exception("Unauthorized");
    case 404:
      throw Exception("Not Found");
    case 500:
      throw Exception("Internal Server Error");
    default:
      throw Exception(
        "Error occurred while Communication with Server with StatusCode: ${response.statusCode}",
      );
  }
}
