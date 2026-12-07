import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../controller/bottom_nav_controller.dart';
import '../../../controller/favourites_controller.dart';
import '../../../models/favourites.dart';
import '../../../utils/app_assets.dart';
import '../../../utils/app_colors.dart';
import '../../components/favourite_delete_dialog.dart';
import '../../components/favourite_edit_sheet.dart';

class FavouritesEditScreen extends StatefulWidget {
  const FavouritesEditScreen({super.key});

  @override
  State<FavouritesEditScreen> createState() => _FavouritesEditScreenState();
}

class _FavouritesEditScreenState extends State<FavouritesEditScreen> {
  late final FavouritesController favouritesController;

  static const Color _background = Color(0xFFF2F6FF);
  static const Color _mutedText = Color(0xFF7183A7);

  @override
  void initState() {
    super.initState();

    favouritesController = Get.put(FavouritesController());
    favouritesController.fetchFavourites();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Obx(() => _buildHeader(favouritesController.favourites.length)),

              const SizedBox(height: 18),

              Expanded(
                child: Obx(() {
                  final list = favouritesController.favourites;

                  if (favouritesController.isLoading.value && list.isEmpty) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (favouritesController.errorMessage.value.isNotEmpty &&
                      list.isEmpty) {
                    return _buildError(favouritesController.errorMessage.value);
                  }

                  if (list.isEmpty) {
                    return _buildEmpty();
                  }

                  return RefreshIndicator(
                    onRefresh: favouritesController.fetchFavourites,
                    child: ListView.separated(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.only(bottom: 24),
                      itemCount: list.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (context, index) =>
                          _buildFavouriteCard(list[index]),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // "Favorites / N saved cities" + Add button
  Widget _buildHeader(int count) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Favorites',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: AppColors.NavyBlue,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '$count saved ${count == 1 ? 'city' : 'cities'}',
                style: const TextStyle(fontSize: 13, color: _mutedText),
              ),
            ],
          ),
        ),
        // Adding happens from a city's page, so this sends the user to Explore.
        InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: () {
            if (Get.isRegistered<BottomNavController>()) {
              Get.find<BottomNavController>().onItemTapped(0);
            }
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
            decoration: BoxDecoration(
              color: AppColors.BrightBlue,
              borderRadius: BorderRadius.circular(30),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.add, color: Colors.white, size: 18),
                SizedBox(width: 6),
                Text(
                  'Add',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // One saved city: icon tile, name + temp, note, edit and delete buttons
  Widget _buildFavouriteCard(Favourites favourite) {
    final city = favourite.city;
    final condition =
    (city?.weather?.condition?.label ?? city?.weather?.condition?.code ?? '')
        .toLowerCase();

    final temp = city?.weather?.temperatureC;
    final tempText = temp == null ? '--' : '${temp.round()}°';

    final note = (favourite.note ?? '').trim();

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14326BFF),
            blurRadius: 16,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          _buildWeatherTile(condition),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${city?.name ?? ''} $tempText',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: AppColors.NavyBlue,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.edit, size: 11, color: _mutedText),
                    const SizedBox(width: 5),
                    Expanded(
                      child: Text(
                        note.isEmpty ? 'No note' : '\u201C$note\u201D',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          color: _mutedText,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          // Pencil -> edit note (PATCH)
          _actionButton(
            icon: Icons.edit,
            iconColor: AppColors.BrightBlue,
            background: const Color(0xFFE8EFFF),
            onTap: () => showFavouriteEditSheet(
              context,
              favourite: favourite,
              controller: favouritesController,
            ),
          ),

          const SizedBox(width: 8),

          // Trash -> delete favourite (DELETE)
          _actionButton(
            icon: Icons.delete_outline_rounded,
            iconColor: AppColors.BrightRed,
            background: AppColors.lightRed,
            onTap: () => showFavouriteDeleteDialog(
              context,
              favourite: favourite,
              controller: favouritesController,
            ),
          ),
        ],
      ),
    );
  }

  // Sun/cloud tile: yellow for sunny conditions, blue for cloudy / rainy
  Widget _buildWeatherTile(String condition) {
    final isRain = condition.contains('rain') ||
        condition.contains('drizzle') ||
        condition.contains('storm') ||
        condition.contains('thunder');
    final isPartly = condition.contains('partly');
    final isSunny = condition.contains('clear') || condition.contains('sun');

    Widget icon;
    Color tile;

    if (isRain) {
      tile = const Color(0xFFE8EFFF);
      icon = SvgPicture.asset(AppAssets.rainIcon, width: 26, height: 26);
    } else if (isPartly) {
      tile = const Color(0xFFFFF0C2);
      icon = SvgPicture.asset(AppAssets.cloudIcon, width: 26, height: 26);
    } else if (isSunny) {
      tile = const Color(0xFFFFF0C2);
      icon = const Icon(
        Icons.wb_sunny_outlined,
        color: Color(0xFFFFB800),
        size: 26,
      );
    } else {
      tile = const Color(0xFFE8EFFF);
      icon = Icon(
        Icons.cloud_outlined,
        color: AppColors.BrightBlue,
        size: 26,
      );
    }

    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        color: tile,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(child: icon),
    );
  }

  Widget _actionButton({
    required IconData icon,
    required Color iconColor,
    required Color background,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, size: 17, color: iconColor),
      ),
    );
  }

  Widget _buildEmpty() {
    return RefreshIndicator(
      onRefresh: favouritesController.fetchFavourites,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          const SizedBox(height: 80),
          Center(
            child: Icon(
              Icons.favorite_border,
              size: 44,
              color: AppColors.greyBlue,
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(
              'No favourites yet',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppColors.NavyBlue,
              ),
            ),
          ),
          const SizedBox(height: 4),
          const Center(
            child: Text(
              'Save a city from Explore and it shows up here.',
              style: TextStyle(fontSize: 13, color: _mutedText),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildError(String message) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 13, color: _mutedText),
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: favouritesController.fetchFavourites,
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}
