import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'storage_service.dart';

class AuthService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Send OTP to phone number
  static Future<void> sendOTP(String phoneNumber) async {
    await _auth.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      verificationCompleted: (PhoneAuthCredential credential) async {
        // Auto-verification completed
        await _auth.signInWithCredential(credential);
      },
      verificationFailed: (FirebaseAuthException e) {
        throw Exception('Verification failed: ${e.message}');
      },
      codeSent: (String verificationId, int? resendToken) {
        // Store verification ID for later use
        StorageService.saveVerificationId(verificationId);
      },
      codeAutoRetrievalTimeout: (String verificationId) {
        StorageService.saveVerificationId(verificationId);
      },
      timeout: const Duration(seconds: 60),
    );
  }

  // Verify OTP
  static Future<User?> verifyOTP(String otp) async {
    try {
      final verificationId = await StorageService.getVerificationId();
      if (verificationId == null) {
        throw Exception('Verification ID not found');
      }

      final credential = PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: otp,
      );

      final userCredential = await _auth.signInWithCredential(credential);
      return userCredential.user;
    } catch (e) {
      throw Exception('OTP verification failed: $e');
    }
  }

  // Test OTP verification (for development)
  static Future<User?> verifyTestOTP(String phoneNumber, String otp) async {
    // Accept both formats: +918602074069 or 8602074069
    if ((phoneNumber == '+918602074069' || phoneNumber == '8602074069') && otp == '123456') {
      // Save user data for testing - always save with country code
      final fullPhoneNumber = phoneNumber.startsWith('+91') ? phoneNumber : '+91$phoneNumber';
      await StorageService.saveUserPhone(fullPhoneNumber);
      await StorageService.setLoggedIn(true);
      // Return null since we're using mock authentication
      return null;
    }
    throw Exception('Invalid OTP');
  }

  // Get current user
  static User? getCurrentUser() {
    return _auth.currentUser;
  }

  // Sign out
  static Future<void> signOut() async {
    await _auth.signOut();
    await StorageService.clearAllData();
  }

  // Check if user exists in Firestore
  static Future<bool> userExists(String phoneNumber) async {
    try {
      final doc = await _firestore
          .collection('users')
          .doc(phoneNumber)
          .get();
      return doc.exists;
    } catch (e) {
      return false;
    }
  }

  // Create user profile in Firestore
  static Future<void> createUserProfile({
    required String phoneNumber,
    required String name,
    required String location,
    required double latitude,
    required double longitude,
  }) async {
    await _firestore.collection('users').doc(phoneNumber).set({
      'phoneNumber': phoneNumber,
      'name': name,
      'location': location,
      'latitude': latitude,
      'longitude': longitude,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  // Update user profile
  static Future<void> updateUserProfile({
    required String phoneNumber,
    String? name,
    String? location,
    double? latitude,
    double? longitude,
  }) async {
    final updateData = <String, dynamic>{
      'updatedAt': FieldValue.serverTimestamp(),
    };

    if (name != null) updateData['name'] = name;
    if (location != null) updateData['location'] = location;
    if (latitude != null) updateData['latitude'] = latitude;
    if (longitude != null) updateData['longitude'] = longitude;

    await _firestore.collection('users').doc(phoneNumber).update(updateData);
  }

  // Get user profile
  static Future<Map<String, dynamic>?> getUserProfile(String phoneNumber) async {
    try {
      final doc = await _firestore
          .collection('users')
          .doc(phoneNumber)
          .get();

      if (doc.exists) {
        return doc.data();
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}

