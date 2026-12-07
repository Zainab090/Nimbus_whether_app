class ApiEndpoints {
  static const String baseUrl =
      'https://nimbus-api-vtoz.onrender.com/api/v1';

  // Cities
  static String citiesUrl = '$baseUrl/cities?page=1&limit=8';

  static String getCitiesUrl(int page, int limit) {
    return '$baseUrl/cities?page=$page&limit=$limit';
  }

  static String getSearchCities(String search) {
    return '$baseUrl/cities?search=${Uri.encodeQueryComponent(search)}';
  }

  static String getRegionUrl(String region) {
    return '$baseUrl/cities?region=${Uri.encodeQueryComponent(region)}';
  }

  // City details
  static String getCityDetailUrl(String citySlug) {
    return '$baseUrl/cities/${Uri.encodeComponent(citySlug)}';
  }

  // Current weather
  static String getWeatherUrl(String citySlug) {
    return '$baseUrl/cities/${Uri.encodeComponent(citySlug)}/weather';
  }

  // Forecast
  static String getForecastUrl(String citySlug, int days) {
    return '$baseUrl/cities/${Uri.encodeComponent(citySlug)}/forecast?days=$days';
  }

  // Places
  static String getPlacesUrl(String citySlug) {
    return '$baseUrl/cities/${Uri.encodeComponent(citySlug)}/places';
  }

  // Authentication
  static String loginUrl = '$baseUrl/auth/login';
  static String signupUrl = '$baseUrl/auth/register';

  static String getFavouritesUrl='$baseUrl/favorites';

  // ---- Favourites: edit (PATCH) & delete (DELETE) -------------------------
  // {{baseUrl}}/favorites/{{favoriteId}}
  static String getFavouriteByIdUrl(int favouriteId) {
    return '$baseUrl/favorites/$favouriteId';
  }

}