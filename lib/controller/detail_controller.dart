
import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../models/city_detail.dart';
import '../models/forecast.dart';
import '../models/places.dart';
import '../models/whether.dart';
import '../services/api_services/api_endpoints.dart';
import '../services/api_services/api_services.dart';

class DetailController extends GetxController {
  final String citySlug;

  DetailController({required this.citySlug});

  // Observable variables
  final Rxn<City> city = Rxn<City>();

  final Rxn<Forecast> forecast = Rxn<Forecast>();

  final Rxn<Whether> weather = Rxn<Whether>();

  final RxList<Places> places = <Places>[].obs;

  final RxBool isLoading = false.obs;

  final RxString errorMessage = ''.obs;
  final RxBool isFavorite = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCityDetails();
  }

  // Fetch all city details
  Future<void> fetchCityDetails() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      await Future.wait([
        getCityDetails(),
        getWeather(),
        getForecast(),
        getPlaces(),
      ]);
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  // Get city information
  Future<void> getCityDetails() async {
    final response = await http.get(
      Uri.parse(ApiEndpoints.getCityDetailUrl(citySlug)),
    );

    if (response.statusCode == 200) {
      city.value = cityFromJson(response.body);
    } else {
      throw Exception('Failed to load city details');
    }
  }

  // Get current weather
  Future<void> getWeather() async {
    final response = await http.get(
      Uri.parse(ApiEndpoints.getWeatherUrl(citySlug)),
    );

    if (response.statusCode == 200) {
      weather.value = whetherFromJson(response.body);
    } else {
      throw Exception('Failed to load weather');
    }
  }

  // Get forecast
  Future<void> getForecast() async {
    final response = await http.get(
      Uri.parse(ApiEndpoints.getForecastUrl(citySlug, 7)),
    );

    if (response.statusCode == 200) {
      forecast.value = forecastFromJson(response.body);
    } else {
      throw Exception('Failed to load forecast');
    }
  }

  // Get places
  Future<void> getPlaces() async {
    final response = await http.get(
      Uri.parse(ApiEndpoints.getPlacesUrl(citySlug)),
    );

    if (response.statusCode == 200) {
      final result = pLacesFromJson(response.body);
      places.assignAll(result.data ?? []);
    } else {
      throw Exception('Failed to load places');
    }
  }

  // Refresh all data
  Future<void> refreshCityDetails() async {
    await fetchCityDetails();
  }

  //create favourites
  Future<void> addToFav(String notes) async {
    try {
      isLoading.value = true;

      var responseFormAPI = await ApiServices().postMethod(
        ApiEndpoints.getFavouritesUrl,
        {
          "cityId": citySlug,
          "notes": notes,
        },
      );

      print("Response From API: $responseFormAPI");

      isFavorite.value = true;

    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
// toggleFavourite(){
//     // isFavourite.value=!isFavourite.value;
//     if
// }

}
