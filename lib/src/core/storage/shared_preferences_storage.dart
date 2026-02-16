import 'package:shared_preferences/shared_preferences.dart';

import 'key_value_storage.dart';

class SharedPreferencesStorage implements KeyValueStorage {
  const SharedPreferencesStorage(this._sharedPreferences);

  final SharedPreferences _sharedPreferences;

  @override
  bool? getBool(String key) => _sharedPreferences.getBool(key);

  @override
  String? getString(String key) => _sharedPreferences.getString(key);

  @override
  Future<void> setBool(String key, bool value) async {
    await _sharedPreferences.setBool(key, value);
  }

  @override
  Future<void> setString(String key, String value) async {
    await _sharedPreferences.setString(key, value);
  }
}
