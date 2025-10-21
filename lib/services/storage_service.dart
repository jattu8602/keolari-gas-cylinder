import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class StorageService {
  static const _storage = FlutterSecureStorage();

  // Keys for storage
  static const String _userPhoneKey = 'user_phone';
  static const String _userNameKey = 'user_name';
  static const String _userLocationKey = 'user_location';
  static const String _userLatitudeKey = 'user_latitude';
  static const String _userLongitudeKey = 'user_longitude';
  static const String _isLoggedInKey = 'is_logged_in';
  static const String _isProfileCompleteKey = 'is_profile_complete';
  static const String _verificationIdKey = 'verification_id';

  // Phone number storage
  static Future<void> saveUserPhone(String phone) async {
    await _storage.write(key: _userPhoneKey, value: phone);
  }

  static Future<String?> getUserPhone() async {
    return await _storage.read(key: _userPhoneKey);
  }

  // User name storage
  static Future<void> saveUserName(String name) async {
    await _storage.write(key: _userNameKey, value: name);
  }

  static Future<String?> getUserName() async {
    return await _storage.read(key: _userNameKey);
  }

  // User location storage
  static Future<void> saveUserLocation(String location) async {
    await _storage.write(key: _userLocationKey, value: location);
  }

  static Future<String?> getUserLocation() async {
    return await _storage.read(key: _userLocationKey);
  }

  // User coordinates storage
  static Future<void> saveUserCoordinates(double latitude, double longitude) async {
    await _storage.write(key: _userLatitudeKey, value: latitude.toString());
    await _storage.write(key: _userLongitudeKey, value: longitude.toString());
  }

  static Future<Map<String, double?>> getUserCoordinates() async {
    final latStr = await _storage.read(key: _userLatitudeKey);
    final lngStr = await _storage.read(key: _userLongitudeKey);

    return {
      'latitude': latStr != null ? double.tryParse(latStr) : null,
      'longitude': lngStr != null ? double.tryParse(lngStr) : null,
    };
  }

  // Login status storage
  static Future<void> setLoggedIn(bool isLoggedIn) async {
    await _storage.write(key: _isLoggedInKey, value: isLoggedIn.toString());
  }

  static Future<bool> isLoggedIn() async {
    final value = await _storage.read(key: _isLoggedInKey);
    return value == 'true';
  }

  // Profile completion status
  static Future<void> setProfileComplete(bool isComplete) async {
    await _storage.write(key: _isProfileCompleteKey, value: isComplete.toString());
  }

  static Future<bool> isProfileComplete() async {
    final value = await _storage.read(key: _isProfileCompleteKey);
    return value == 'true';
  }

  // Clear all data (logout)
  static Future<void> clearAllData() async {
    await _storage.deleteAll();
  }

  // Verification ID storage
  static Future<void> saveVerificationId(String verificationId) async {
    await _storage.write(key: _verificationIdKey, value: verificationId);
  }

  static Future<String?> getVerificationId() async {
    return await _storage.read(key: _verificationIdKey);
  }

  // Clear specific data
  static Future<void> clearUserData() async {
    await _storage.delete(key: _userPhoneKey);
    await _storage.delete(key: _userNameKey);
    await _storage.delete(key: _userLocationKey);
    await _storage.delete(key: _userLatitudeKey);
    await _storage.delete(key: _userLongitudeKey);
    await _storage.delete(key: _isLoggedInKey);
    await _storage.delete(key: _isProfileCompleteKey);
    await _storage.delete(key: _verificationIdKey);
  }
}
