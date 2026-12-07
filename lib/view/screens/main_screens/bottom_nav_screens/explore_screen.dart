
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import 'package:nimbus_whether_app/controller/explore_controller.dart';
import 'package:nimbus_whether_app/utils/app_assets.dart';
import 'package:nimbus_whether_app/view/components/custom_text_fields.dart';

import '../../../../models/get_cities_model.dart';
import '../city_detail.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final ExploreController exploreController =
  Get.put(ExploreController());

  String selectedRegion = 'All';

  final TextEditingController searchController =
  TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F6FF),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Header
              Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Good evening',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF7183A7),
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Demo Student',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF102344),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 44,
                    height: 44,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: Color(0xFF326BFF),
                      shape: BoxShape.circle,
                    ),
                    child: const Text(
                      'DS',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Search
              CustomTextField(
                prefixIcon: Icons.search,
                hintText: 'Search cities or countries...',
                textFieldController: searchController,
                onChanged: (value) {
                  exploreController.getSearchCities(value);
                },
                onPrefixTap: () {
                  exploreController.getSearchCities(
                    searchController.text,
                  );
                },
              ),

              const SizedBox(height: 16),

              // Region filters
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Obx(
                      () => Row(
                    children: exploreController.regionsList.map((region) {
                      final bool selected =
                          selectedRegion == region.name;

                      return InkWell(
                        borderRadius: BorderRadius.circular(25),
                        onTap: () async {
                          setState(() {
                            selectedRegion = region.name;
                          });

                          if (region.name == 'All') {
                            searchController.clear();
                            await exploreController.getCities(1, 4);
                          } else {
                            searchController.clear();
                            await exploreController.getSearchRegions(
                              region.name,
                            );
                          }
                        },
                        child: Container(
                          margin: const EdgeInsets.only(right: 8),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 11,
                          ),
                          decoration: BoxDecoration(
                            color: selected
                                ? const Color(0xFF326BFF)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(25),
                            border: Border.all(
                              color: selected
                                  ? const Color(0xFF326BFF)
                                  : const Color(0xFFDCE5F8),
                            ),
                          ),
                          child: Text(
                            '${region.name} (${region.count})',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: selected
                                  ? Colors.white
                                  : const Color(0xFF61769A),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              // Cities heading
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Cities',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF102344),
                    ),
                  ),
                  Obx(
                        () => Text(
                      '${searchController.text.isEmpty
                          ? exploreController.listOfCities.length
                          : exploreController.listOfSearchCities.length}',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              // City lists
              Expanded(
                child: Obx(() {
                  if (exploreController.isLoading.value) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  final bool isSearching =
                      searchController.text.isNotEmpty;

                  final cities = isSearching
                      ? exploreController.listOfSearchCities
                      : exploreController.listOfCities;

                  if (cities.isEmpty) {
                    return const Center(
                      child: Text('No cities found'),
                    );
                  }

                  return ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: cities.length +
                        ((!isSearching &&
                            (exploreController.responseModel.meta
                                ?.hasNext ??
                                false))
                            ? 1
                            : 0),
                    itemBuilder: (context, index) {

                      // Load more
                      if (index == cities.length) {
                        final pageNumber =
                            exploreController.responseModel.meta?.page ?? 1;

                        final totalPages =
                            exploreController.responseModel.meta?.totalPages ??
                                1;

                        return InkWell(
                          onTap: () async {
                            await exploreController.getCities(
                              pageNumber + 1,
                              4,
                            );
                          },
                          child: Container(
                            height: 48,
                            margin: const EdgeInsets.only(bottom: 12),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE2EBFF),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              'Load more · page $pageNumber of $totalPages',
                              style: const TextStyle(
                                color: Color(0xFF326BFF),
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        );
                      }

                      final cityData = cities[index];

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(20),

                          // Navigate to city details
                          onTap: () {
                            if (cityData.id == null || cityData.id!.isEmpty) {
                              Get.snackbar(
                                'Error',
                                'City slug is missing',
                              );
                              return;
                            }

                            Get.to(
                                  () => CityDetailScreen(
                                citySlug: cityData.id!,
                              ),
                            );
                          },
                          child: _buildCityCard(
                            city: cityData.name ?? '',
                            country: cityData.country ?? '',
                            region: cityData.region ?? '',
                            temperature:
                            cityData.weather?.temperatureC?.toString() ??
                                '--',
                            icon:
                            cityData.weather?.condition?.icon ?? '',
                          ),
                        ),
                      );
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // City card UI
  Widget _buildCityCard({
    required String city,
    required String country,
    required String region,
    required String temperature,
    required String icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [

          // Weather icon
          Container(
            width: 52,
            height: 52,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: icon.toLowerCase().contains('rain')
                  ? const Color(0xFFE5EDFF)
                  : const Color(0xFFFFF2CC),
              borderRadius: BorderRadius.circular(14),
            ),
            child: icon.toLowerCase().contains('rain')
                ? SvgPicture.asset(
              AppAssets.rainIcon,
              width: 30,
              height: 30,
            )
                : Icon(
              icon.toLowerCase().contains('sun') ||
                  icon.toLowerCase().contains('clear')
                  ? Icons.wb_sunny_outlined
                  : Icons.cloud_outlined,
              size: 30,
              color: const Color(0xFFFFB800),
            ),
          ),

          const SizedBox(width: 14),

          // City information
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  city,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF102344),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '$country · $region',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF7183A7),
                  ),
                ),
              ],
            ),
          ),

          // Temperature
          Text(
            temperature,
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: Color(0xFF102344),
            ),
          ),
        ],
      ),
    );
  }
}
