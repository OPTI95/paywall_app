import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  static SharedPreferences get _instance {
    assert(_prefs != null, 'LocalStorage не инициализирован. Вызови LocalStorage.init() в main().');
    return _prefs!;
  }

  // ──── Boolean ────
  static Future<void> setBool(String key, bool value) =>
      _instance.setBool(key, value);

  static bool getBool(String key, {bool defaultValue = false}) =>
      _instance.getBool(key) ?? defaultValue;

  // ──── String ────
  static Future<void> setString(String key, String value) =>
      _instance.setString(key, value);

  static String? getString(String key) => _instance.getString(key);

  // ──── Remove ────
  static Future<void> remove(String key) => _instance.remove(key);

  static Future<void> clear() => _instance.clear();
}
