import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/favourites_controller.dart';
import '../../models/favourites.dart';
import '../../utils/app_colors.dart';

/// Opens the "Remove <city>?" confirmation dialog for one favourite.
Future<void> showFavouriteDeleteDialog(
    BuildContext context, {
      required Favourites favourite,
      required FavouritesController controller,
    }) {
  return showDialog<void>(
    context: context,
    barrierColor: const Color(0x730B1B3A),
    builder: (_) => _FavouriteDeleteDialog(
      favourite: favourite,
      controller: controller,
    ),
  );
}

class _FavouriteDeleteDialog extends StatelessWidget {
  final Favourites favourite;
  final FavouritesController controller;

  const _FavouriteDeleteDialog({
    required this.favourite,
    required this.controller,
  });

  static const Color _deleteRed = Color(0xFFE5484D);

  Future<void> _onDelete(BuildContext context) async {
    final id = favourite.id;
    if (id == null) {
      Navigator.of(context).pop();
      return;
    }

    final deleted = await controller.deleteFavourite(id);

    if (deleted && context.mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final cityName = favourite.city?.name ?? 'this city';
    final note = (favourite.note ?? '').trim();

    final message = note.isEmpty
        ? 'This removes $cityName from your favorites.'
        : 'This deletes \u201C$note\u201D from your favorites.';

    return Obx(() {
      final deleting = controller.isDeleting.value;

      return PopScope(
        // Back button / tapping outside is ignored while the request runs.
        canPop: !deleting,
        child: Dialog(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 40),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Trash icon in a soft red circle
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: AppColors.lightRed,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.delete_outline_rounded,
                    color: AppColors.BrightRed,
                    size: 24,
                  ),
                ),

                const SizedBox(height: 14),

                Text(
                  'Remove $cityName?',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppColors.NavyBlue,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 12.5,
                    height: 1.4,
                    color: Color(0xFF5A6B8C),
                  ),
                ),

                const SizedBox(height: 18),

                // Delete
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: deleting ? null : () => _onDelete(context),
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      backgroundColor: _deleteRed,
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: const Color(0xFFF0A3A6),
                      disabledForegroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: deleting
                        ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.2,
                        color: Colors.white,
                      ),
                    )
                        : const Text(
                      'Delete',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                // Cancel
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: OutlinedButton(
                    onPressed:
                    deleting ? null : () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.NavyBlue,
                      side: const BorderSide(color: Color(0xFFE8EDF8)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      'Cancel',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
