import 'package:get_storage/get_storage.dart';

class LocalStorage {

  // made to save the data to local storage
  static String saveData({required String key, required String dataToSave}) {
    final box = GetStorage();
    box.write(key, dataToSave);
    return key;
  }

  // made to get the data from local storage
  static String getData({required String key}) {
    final box = GetStorage();
    return (box.read(key) ?? "");
  }

  static String deleteData({required String key}) {
    final box = GetStorage();
    box.remove(key);
    return key;
  }
}
