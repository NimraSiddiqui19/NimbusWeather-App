class ApiEndpoints {
  //~~~~~~~~~~~Base URL~~~~~~~~~~~~~~~~~~~~~~~~~//
  static String baseUrl = "https://nimbus-api-vtoz.onrender.com/api/v1";

  //~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~//
  // cities url
  static String citiesUrl = "$baseUrl/cities?page=1&limit=8";
  static String loginUrl = "$baseUrl/auth/login";
  static String registerUrl = "$baseUrl/auth/register";
  static String favEndpoint = "$baseUrl/favorites";

  // static String getCitiesUrl = "$baseUrl/cities?page=1&limit=1";
  static String getCitiesUrl(int page, int limit) {
    return "$baseUrl/cities?page=$page&limit=$limit";
  }

  // static String getCitiesUrl = "$baseUrl/cities?page=1&limit=1";
  static String getSearchedCitiesUrl(String searchText) {
    return "$baseUrl/cities?search=$searchText";
  }

  static String getFilteredCitiesUrl(String filterText) {
    return "$baseUrl/cities?region=$filterText";
  }
  static String getRegions = "$baseUrl/cities/regions";

  //~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~//
  // city details url (/cities/{citySlug})
  static String getCityDetailsUrl(String citySlug) {
    return "$baseUrl/cities/$citySlug";
  }

  // city weather url (/cities/{citySlug}/weather)
  static String getCityWeatherUrl(String citySlug) {
    return "$baseUrl/cities/$citySlug/weather";
  }

  // city forecast url (/cities/{citySlug}/forecast?days={days})
  static String getCityForecastUrl(String citySlug, int days) {
    return "$baseUrl/cities/$citySlug/forecast?days=$days";
  }

  // city places url (/cities/{citySlug}/places)
  static String getCityPlacesUrl(String citySlug) {
    return "$baseUrl/cities/$citySlug/places";
  }

}
