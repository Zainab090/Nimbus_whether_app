import 'package:get/get.dart';
import 'package:nimbus_whether_app/models/get_cities_model.dart';

import '../services/api_services/api_endpoints.dart';
import '../services/api_services/api_services.dart';

class ExploreController extends GetxController{

@override
void onInit() {
  super.onInit();
  getCities(1, 4);
}
RxBool isLoading=false.obs;
GetCitiesModel responseModel=GetCitiesModel();
RxList<Cities> listOfCities =<Cities>[].obs;
RxList<Cities> listOfSearchCities =<Cities>[].obs;
// RxList<Cities> listOfRegions =<Cities>[].obs;
RxList<dynamic> regionsList = [].obs;

Meta searchedMetaData =Meta();

getCities(int page,int limit)async {
    try {
      isLoading.value = true;
      var responseFormAPI = await ApiServices().getMethod(
          ApiEndpoints.getCitiesUrl(page, limit),
      );
      responseModel=getCitiesModelFromJson(responseFormAPI);
      for (var element in responseModel.data!) {
        listOfCities.add(element);
      }
      print("Resp Model --->${responseModel.data?.length}");
      isLoading.value=false;
      print("Response From API"+responseFormAPI.toString());

    } catch (e) {
      isLoading.value = false;
      Get.snackbar("Error", e.toString());

    }
  }

// Future<void> getCitiesOnSearch(String search) async {
//   try {
//     isLoading.value = true;
//
//     // Clear previous search results
//     listOfCities.clear();
//
//     // API request
//     var responseFromAPI = await ApiServices().getMethod(
//       ApiEndpoints.getSearchCities(search),
//     );
//
//     // Parse response
//     responseModel = getCitiesModelFromJson(responseFromAPI);
//
//     // Add search results
//     if (responseModel.data != null) {
//       listOfCities.assignAll(responseModel.data!);
//     }
//
//     print("Search Results ---> ${listOfCities.length}");
//     print("Response From API ---> $responseFromAPI");
//
//   } catch (e) {
//     Get.snackbar("Error", e.toString());
//   } finally {
//     isLoading.value = false;
//   }
// }


  getSearchCities(String search)async{
    try{
      isLoading.value = true;
      var responseFromAPI = await ApiServices().getMethod(
        ApiEndpoints.getSearchCities(search),

      );
      GetCitiesModel respVar=getCitiesModelFromJson(responseFromAPI);
      searchedMetaData=respVar.meta!;
      listOfSearchCities.clear();
      //responseModel=getCitiesModelFromJson(responseFromAPI);
      for(var element in respVar.data!){listOfSearchCities.add(element);}
      print("Searched cities--> ${listOfSearchCities.length}");


      isLoading.value = false;
      print("Response from API " + responseFromAPI.toString());
    }
    catch(e){
      isLoading.value=false;
      Get.snackbar("Error", e.toString());
    }
  }


  getSearchRegions(String region)async{
    try{
      isLoading.value = true;
      var responseFromAPI = await ApiServices().getMethod(
        ApiEndpoints.getRegionUrl(region),

      );
      GetCitiesModel respVar=getCitiesModelFromJson(responseFromAPI);
      searchedMetaData=respVar.meta!;
      regionsList.clear();
      //responseModel=getCitiesModelFromJson(responseFromAPI);
      for(var element in respVar.data!){regionsList.add(element);}
      print("Searched cities--> ${regionsList.length}");


      isLoading.value = false;
      print("Response from API " + responseFromAPI.toString());
    }
    catch(e){
      isLoading.value=false;
      Get.snackbar("Error", e.toString());
    }
  }

}