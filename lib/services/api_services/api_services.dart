
import 'dart:convert';

import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:http/http.dart' as http;
import 'package:nimbus_whether_app/services/api_services/api_headers.dart';

class ApiServices {
  getMethod(String completeUrl) async {
    http.Response response = await http.get(
      Uri.parse(
        completeUrl
      ),
    );

    return returnResponse(response);
  }



  postMethod(
      String completeUrl,
      Map<String, dynamic>? apiBody,
      {bool? isAccessToken}
      ) async {
    print("POST URL: $completeUrl");
    print("Request Body: ${jsonEncode(apiBody)}");

    final response = await http.post(
      Uri.parse(completeUrl),
      body:jsonEncode(apiBody),
      headers: (isAccessToken ?? false)
        ?ApiHeaders.headerWithContentTypeJsonOnly()
        :ApiHeaders.headerWithTokenAndContentTypeJson()
    );

    return returnResponse(response);
  }

  // ---- Added for Favourites screen (all send the Bearer token) -----------

  // GET with token, e.g. {{baseUrl}}/favorites
  getMethodWithToken(String completeUrl) async {
    print("GET URL: $completeUrl");

    final response = await http.get(
      Uri.parse(completeUrl),
      headers: ApiHeaders.headerWithTokenAndContentTypeJson(),
    );

    return returnResponse(response);
  }

  // PATCH {{baseUrl}}/favorites/{{favoriteId}}
  patchMethod(
      String completeUrl,
      Map<String, dynamic>? apiBody,
      ) async {
    print("PATCH URL: $completeUrl");
    print("Request Body: ${jsonEncode(apiBody)}");

    final response = await http.patch(
      Uri.parse(completeUrl),
      body: jsonEncode(apiBody),
      headers: ApiHeaders.headerWithTokenAndContentTypeJson(),
    );

    return returnResponse(response);
  }

  // DELETE {{baseUrl}}/favorites/{{favoriteId}}
  deleteMethod(String completeUrl) async {
    print("DELETE URL: $completeUrl");

    final response = await http.delete(
      Uri.parse(completeUrl),
      headers: ApiHeaders.headerWithTokenAndContentTypeJson(),
    );

    // A successful DELETE commonly answers 204 No Content, which
    // returnResponse() does not list as a success status.
    if (response.statusCode == 204) {
      print("Status Code: 204");
      return response.body;
    }

    return returnResponse(response);
  }

}

// returnResponse(http.Response response) {
//   switch (response.statusCode) {
//     case 200:
//     case 201:
//     return response.body;
//     case 400:
//       throw Exception("Bad Request.");
//     case 401:
//       throw Exception("Unauthenticated");
//     case 403:
//       throw Exception("Unauthorized");
//     case 404:
//       throw Exception("Not Found.");
//     case 500:
//       throw Exception("Internal server Error");
//     default:
//       throw Exception("Unhandled Status Code: ${response}");
//   }
// }


dynamic returnResponse(http.Response response) {
  print("Status Code: ${response.statusCode}");
  print("Response Body: ${response.body}");

  switch (response.statusCode) {
    case 200:
    case 201:
      return response.body;

    case 400:
      throw Exception("Bad Request");

    case 401:
      throw Exception("Unauthenticated");

    case 403:
      throw Exception("Forbidden");

    case 404:
      throw Exception("Not Found");

    case 422:
      throw Exception("Validation Error");
    // case 409:
      // throw Exception("User already existed.");

    case 409:
      var res=jsonDecode(response.body);
      Get.snackbar("Error", res['error']['message'],);
      throw Exception (res['error']['message'],);

    default:
      throw Exception(
        "Status ${response.statusCode}: ${response.body}",
      );
  }
}
