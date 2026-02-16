abstract interface class KeyValueStorage {
  bool? getBool(String key);

  Future<void> setBool(String key, bool value);

  String? getString(String key);

  Future<void> setString(String key, String value);
}
