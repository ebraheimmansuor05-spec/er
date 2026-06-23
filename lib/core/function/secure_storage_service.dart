// import 'package:flutter_secure_storage/flutter_secure_storage.dart';

// class SecureStorageService {
//   static const _authTokenKey = 'auth_token';
//   static const _userEmailKey = 'user_email';
//   static const _userIdKey = 'user_id';

//   static const FlutterSecureStorage _storage = FlutterSecureStorage(
//     aOptions: AndroidOptions(
//       keyCipherAlgorithm:
//           KeyCipherAlgorithm.RSA_ECB_OAEPwithSHA_256andMGF1Padding,
//       storageCipherAlgorithm: StorageCipherAlgorithm.AES_GCM_NoPadding,
//       resetOnError: true,
//     ),
//     iOptions: IOSOptions(
//       accessibility:
//           KeychainAccessibility.first_available_when_unlocked_this_device_only,
//     ),
//   );

//   static Future<bool> saveAuthToken(String token) async {
//     try {
//       await _storage.write(key: _authTokenKey, value: token);
//       return true;
//     } catch (e) {
//       print('Error saving auth token: $e');
//       return false;
//     }
//   }

//   static Future<String?> getAuthToken() async {
//     try {
//       return await _storage.read(key: _authTokenKey);
//     } catch (e) {
//       print('Error reading auth token: $e');
//       return null;
//     }
//   }

//   static Future<bool> saveUserEmail(String email) async {
//     try {
//       await _storage.write(key: _userEmailKey, value: email);
//       return true;
//     } catch (e) {
//       print('Error saving user email: $e');
//       return false;
//     }
//   }

//   static Future<String?> getUserEmail() async {
//     try {
//       return await _storage.read(key: _userEmailKey);
//     } catch (e) {
//       print('Error reading user email: $e');
//       return null;
//     }
//   }

//   static Future<bool> saveUserId(String userId) async {
//     try {
//       await _storage.write(key: _userIdKey, value: userId);
//       return true;
//     } catch (e) {
//       print('Error saving user id: $e');
//       return false;
//     }
//   }

//   static Future<String?> getUserId() async {
//     try {
//       return await _storage.read(key: _userIdKey);
//     } catch (e) {
//       print('Error reading user id: $e');
//       return null;
//     }
//   }

//   static Future<bool> deleteAuthToken() async {
//     try {
//       await _storage.delete(key: _authTokenKey);
//       return true;
//     } catch (e) {
//       print('Error deleting auth token: $e');
//       return false;
//     }
//   }

//   static Future<bool> deleteAllSecureData() async {
//     try {
//       await _storage.deleteAll();
//       return true;
//     } catch (e) {
//       print('Error deleting all secure data: $e');
//       return false;
//     }
//   }

//   static Future<bool> isUserLoggedIn() async {
//     final token = await getAuthToken();
//     return token != null && token.isNotEmpty;
//   }
// }
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  static const String _authTokenKey = 'auth_token';
  static const String _userEmailKey = 'user_email';
  static const String _userIdKey = 'user_id';

  static final FlutterSecureStorage _storage = FlutterSecureStorage(
    aOptions: const AndroidOptions(
      keyCipherAlgorithm:
          KeyCipherAlgorithm.RSA_ECB_OAEPwithSHA_256andMGF1Padding,
      storageCipherAlgorithm: StorageCipherAlgorithm.AES_GCM_NoPadding,
      resetOnError: true,
    ),
    iOptions: const IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
  );

  static Future<bool> saveAuthToken(String token) async {
    try {
      await _storage.write(key: _authTokenKey, value: token);
      return true;
    } catch (e) {
      print('Error saving auth token: $e');
      return false;
    }
  }

  static Future<String?> getAuthToken() async {
    try {
      return await _storage.read(key: _authTokenKey);
    } catch (e) {
      print('Error reading auth token: $e');
      return null;
    }
  }

  static Future<bool> saveUserEmail(String email) async {
    try {
      await _storage.write(key: _userEmailKey, value: email);
      return true;
    } catch (e) {
      print('Error saving user email: $e');
      return false;
    }
  }

  static Future<String?> getUserEmail() async {
    try {
      return await _storage.read(key: _userEmailKey);
    } catch (e) {
      print('Error reading user email: $e');
      return null;
    }
  }

  static Future<bool> saveUserId(String userId) async {
    try {
      await _storage.write(key: _userIdKey, value: userId);
      return true;
    } catch (e) {
      print('Error saving user id: $e');
      return false;
    }
  }

  static Future<String?> getUserId() async {
    try {
      return await _storage.read(key: _userIdKey);
    } catch (e) {
      print('Error reading user id: $e');
      return null;
    }
  }

  static Future<bool> deleteAuthToken() async {
    try {
      await _storage.delete(key: _authTokenKey);
      return true;
    } catch (e) {
      print('Error deleting auth token: $e');
      return false;
    }
  }

  static Future<bool> deleteAllSecureData() async {
    try {
      await _storage.deleteAll();
      return true;
    } catch (e) {
      print('Error deleting all secure data: $e');
      return false;
    }
  }

  static Future<bool> isUserLoggedIn() async {
    final token = await getAuthToken();
    return token != null && token.isNotEmpty;
  }
}
