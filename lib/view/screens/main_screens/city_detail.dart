import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:nimbus_whether_app/controller/detail_controller.dart';

class CityDetailScreen extends StatefulWidget {
  final String citySlug;

  const CityDetailScreen({
    super.key,
    required this.citySlug,
  });

  @override
  State<CityDetailScreen> createState() => _CityDetailScreenState();
}

class _CityDetailScreenState extends State<CityDetailScreen> {
  late final DetailController detailController;

  bool isFavorite = false;

  final Color primaryColor = const Color(0xFF326BFF);
  final Color textColor = const Color(0xFF102344);

  @override
  void initState() {
    super.initState();

    detailController = Get.put(
      DetailController(
        citySlug: widget.citySlug,
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F6FF),
      body: SafeArea(
        child: Obx(() {
          if (detailController.isLoading.value &&
              detailController.city.value == null) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final city = detailController.city.value?.data;
          final weather = detailController.weather.value?.data;
          final forecast =
              detailController.forecast.value?.data ?? [];
          final places = detailController.places;

          if (city == null) {
            return Center(
              child: Text(
                detailController.errorMessage.value.isEmpty
                    ? 'Unable to load city details'
                    : detailController.errorMessage.value,
              ),
            );
          }

          final temperature =
              weather?.temperatureC?.toString() ?? '--';

          final condition =
              weather?.condition?.toString() ?? 'Partly cloudy';

          return RefreshIndicator(
            onRefresh: () async {
              await detailController.fetchCityDetails();
            },
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Back and favorite buttons
                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                    children: [
                      _circleButton(
                        icon: Icons.arrow_back,
                        onTap: () => Get.back(),
                      ),
                      Obx(() => _circleButton(
                        icon: detailController.isFavorite.value
                            ? Icons.favorite
                            : Icons.favorite_border,

                        iconColor: detailController.isFavorite.value
                            ? Colors.red
                            : textColor,

                        onTap: () async {
                          if (!detailController.isFavorite.value) {
                            await detailController.addToFav("Added from city details");
                          }
                        },
                      )),
                    ],
                  ),

                  const SizedBox(height: 14),

                  // Main weather card
                  _buildMainWeatherCard(
                    cityName: city.name ?? '',
                    country: city.country ?? '',
                    region: city.region ?? '',
                    temperature: temperature,
                    condition: condition,
                    feelsLike:
                    weather?.feelsLikeC?.toString() ?? temperature,
                  ),

                  const SizedBox(height: 14),

                  // Weather information
                  Row(
                    children: [
                      Expanded(
                        child: _buildWeatherInfo(
                          icon: Icons.water_drop_outlined,
                          title: 'Humidity',
                          value:
                          '${weather?.humidity ?? '--'}%',
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _buildWeatherInfo(
                          icon: Icons.air,
                          title: 'Wind',
                          value:
                          '${weather?.windKph ?? '--'} km/h',
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _buildWeatherInfo(
                          icon: Icons.sunny,
                          title: 'UV index',
                          value: weather?.uvIndex?.toString() ?? '--',
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 14),

                  // Forecast card
                  _buildForecastCard(forecast),

                  const SizedBox(height: 14),

                  // Places heading
                  Text(
                    'Things to do',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Places list
                  if (places.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(16),
                      child: Text('No places available'),
                    )
                  else
                    ...places.map(
                          (place) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _buildPlaceCard(
                          name: place.name ?? '',
                          type: place.type ?? 'Place',
                        ),
                      ),
                    ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  // Back and favorite circular button
  Widget _circleButton({
    required IconData icon,
    required VoidCallback onTap,
    Color iconColor = const Color(0xFF102344),
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(30),
      child: Container(
        width: 44,
        height: 44,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Color(0x0D326BFF),
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Icon(
          icon,
          color: iconColor,
          size: 24,
        ),
      ),
    );
  }

  // Main blue weather card
  Widget _buildMainWeatherCard({
    required String cityName,
    required String country,
    required String region,
    required String temperature,
    required String condition,
    required String feelsLike,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF5B8CFF),
            Color(0xFF2453DF),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.location_on_outlined,
                color: Colors.white,
                size: 16,
              ),
              const SizedBox(width: 5),
              Text(
                '$country · $region',
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 13,
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),

          Text(
            cityName,
            style: const TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 8),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '$temperature°',
                style: const TextStyle(
                  fontSize: 64,
                  height: 1.1,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Icon(
                _getWeatherIcon(condition),
                size: 62,
                color: Colors.white,
              ),
            ],
          ),

          const SizedBox(height: 10),

          Text(
            '$condition · Feels like $feelsLike°',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  // Humidity, wind and UV cards
  Widget _buildWeatherInfo({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 13,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: primaryColor,
            size: 17,
          ),
          const SizedBox(height: 5),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Color(0xFF7183A7),
              fontSize: 11,
            ),
          ),
          const SizedBox(height: 3),
          FittedBox(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Five-day forecast
  Widget _buildForecastCard(List forecast) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A326BFF),
            blurRadius: 15,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '5-day forecast',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),

          const SizedBox(height: 14),

          if (forecast.isEmpty)
            const Text('Forecast not available')
          else
            Row(
              children: forecast.take(5).map<Widget>((day) {
                final condition =
                    day.condition?.toString() ?? '';

                return Expanded(
                  child: Column(
                    children: [
                      Text(
                        day.weekday?.toString() ?? '',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF7183A7),
                        ),
                      ),
                      const SizedBox(height: 9),
                      Icon(
                        _getWeatherIcon(condition),
                        color: _getWeatherColor(condition),
                        size: 23,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${day.highC ?? '--'}°',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: textColor,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
        ],
      ),
    );
  }

  // Things to do card
  Widget _buildPlaceCard({
    required String name,
    required String type,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 11,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: const Color(0xFFE8EFFF),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              _getPlaceIcon(type),
              color: primaryColor,
              size: 21,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              name,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
          ),

          const SizedBox(width: 8),

          Text(
            type,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF7183A7),
            ),
          ),
        ],
      ),
    );
  }

  // Weather icon based on condition
  IconData _getWeatherIcon(String condition) {
    final value = condition.toLowerCase();

    if (value.contains('rain') || value.contains('drizzle')) {
      return Icons.cloudy_snowing;
    }

    if (value.contains('thunder')) {
      return Icons.thunderstorm;
    }

    if (value.contains('cloud')) {
      return Icons.cloud_outlined;
    }

    if (value.contains('clear') || value.contains('sun')) {
      return Icons.wb_sunny_outlined;
    }

    return Icons.wb_cloudy_outlined;
  }

  Color _getWeatherColor(String condition) {
    final value = condition.toLowerCase();

    if (value.contains('rain')) {
      return primaryColor;
    }

    return const Color(0xFFFFB800);
  }

  // Place icon based on place type
  IconData _getPlaceIcon(String type) {
    final value = type.toLowerCase();

    if (value.contains('beach')) {
      return Icons.wb_sunny_outlined;
    }

    if (value.contains('museum') ||
        value.contains('landmark') ||
        value.contains('palace')) {
      return Icons.account_balance_outlined;
    }

    if (value.contains('park')) {
      return Icons.park_outlined;
    }

    if (value.contains('restaurant')) {
      return Icons.restaurant_outlined;
    }

    return Icons.place_outlined;
  }
}