import 'package:get/get.dart';

import '../models/favourites.dart';
import '../services/api_services/api_endpoints.dart';
import '../services/api_services/api_services.dart';

class FavouritesController extends GetxController {
  // JSON key the PATCH body uses for the note. The favourites response
  // returns it as "note", so the same key is sent back.
  static const String _noteKey = 'note';

  final RxList<Favourites> favourites = <Favourites>[].obs;

  final RxBool isLoading = false.obs;

  // true while the edit sheet's PATCH request is running ("Saving...")
  final RxBool isSaving = false.obs;

  // true while the delete dialog's DELETE request is running
  final RxBool isDeleting = false.obs;

  final RxString errorMessage = ''.obs;

  String _readable(Object e) => e.toString().replaceFirst('Exception: ', '');

  // GET {{baseUrl}}/favorites
  Future<void> fetchFavourites() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final responseFromAPI = await ApiServices().getMethodWithToken(
        ApiEndpoints.getFavouritesUrl,
      );

      final result = favouritesFromJson(responseFromAPI);
      favourites.assignAll(result.data ?? []);
    } catch (e) {
      errorMessage.value = _readable(e);
    } finally {
      isLoading.value = false;
    }
  }

  // PATCH {{baseUrl}}/favorites/{{favoriteId}}
  // Returns true when the note was saved so the sheet knows it can close.
  Future<bool> updateNote(int favouriteId, String note) async {
    try {
      isSaving.value = true;

      await ApiServices().patchMethod(
        ApiEndpoints.getFavouriteByIdUrl(favouriteId),
        {_noteKey: note},
      );

      final index = favourites.indexWhere((f) => f.id == favouriteId);
      if (index != -1) {
        final old = favourites[index];
        favourites[index] = Favourites(
          id: old.id,
          note: note,
          createdAt: old.createdAt,
          city: old.city,
        );
      }

      Get.snackbar('Success', 'Favourite updated');
      return true;
    } catch (e) {
      Get.snackbar('Error', _readable(e));
      return false;
    } finally {
      isSaving.value = false;
    }
  }

  // DELETE {{baseUrl}}/favorites/{{favoriteId}}
  // Returns true when the favourite was removed so the dialog can close.
  Future<bool> deleteFavourite(int favouriteId) async {
    try {
      isDeleting.value = true;

      await ApiServices().deleteMethod(
        ApiEndpoints.getFavouriteByIdUrl(favouriteId),
      );

      favourites.removeWhere((f) => f.id == favouriteId);

      Get.snackbar('Success', 'Removed from favourites');
      return true;
    } catch (e) {
      Get.snackbar('Error', _readable(e));
      return false;
    } finally {
      isDeleting.value = false;
    }
  }
}
