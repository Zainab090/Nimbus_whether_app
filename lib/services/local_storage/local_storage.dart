import 'package:get_storage/get_storage.dart';

class LocalStorage {
  //save data to the local storage
  static String saveData({required String key,required String dataToSave}){
    final box=GetStorage();

    box.write(key,dataToSave);
    return key;
  }

  //get data from local storage

  static String getData({required String key}){
    final box=GetStorage();

    return (box.read(key))??"";
  }
}