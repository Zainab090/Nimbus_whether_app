import 'package:nimbus_whether_app/services/local_storage/local_storage.dart';
import 'package:nimbus_whether_app/services/local_storage/local_storage_keys.dart';

class ApiHeaders {
  static Map<String,String>headerWithContentTypeJsonOnly(){
    return {"content-type":"application/json"};
  }
  static Map<String,String>headerWithTokenAndContentTypeJson(){
    return {
      "content-type":"application/json",
    "Authorization":
        "Bearer ${LocalStorage.getData(key: LocalStorageKeys.accessToken)}"
    };
  }
}