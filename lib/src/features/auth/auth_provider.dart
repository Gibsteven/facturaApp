import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider with ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  User? _user;
  bool _isSubscribed = false;

  User? get user => _user;
  bool get isSubscribed => _isSubscribed;

  AuthProvider() {
    _loadSubscriptionStatus();
    _auth.authStateChanges().listen((user) {
      _user = user;
      if (user == null) {
        _isSubscribed = false;
        _saveSubscriptionStatus(false);
      }
      notifyListeners();
    });
  }

  Future<void> _loadSubscriptionStatus() async {
    final prefs = await SharedPreferences.getInstance();
    _isSubscribed = prefs.getBool('isSubscribed') ?? false;
    notifyListeners();
  }

  Future<void> _saveSubscriptionStatus(bool isSubscribed) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isSubscribed', isSubscribed);
  }

  Future<void> subscribe() async {
    // Here you would implement your subscription logic (e.g., in-app purchase)
    // For this example, we'll just simulate a successful subscription
    _isSubscribed = true;
    await _saveSubscriptionStatus(true);
    notifyListeners();
  }

  Future<String?> signUp(String email, String password) async {
    try {
      await _auth.createUserWithEmailAndPassword(email: email, password: password);
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  Future<String?> signIn(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }
}
