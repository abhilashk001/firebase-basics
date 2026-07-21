import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthServeice {
  Future<UserCredential?> loginUser(String email, String pass) async {
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: pass,
      );

      return credential;
    } on FirebaseAuthException catch (e) {
      log(getMessageFromErrorCode(e.toString()));
    } catch (e) {
      log(e.toString());
    }
    return null;
  }

  Future<UserCredential?> registerUser(String email, String pass) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: pass);

      return credential;
    } on FirebaseAuthException catch (e) {
      log(getMessageFromErrorCode(e.toString()));
    } catch (e) {
      log(e.toString());
    }
    return null;
  }

  // Source - https://stackoverflow.com/a/63958584
  // Posted by Corentin Houdayer, modified by community. See post 'Timeline' for change history
  // Retrieved 2026-04-30, License - CC BY-SA 4.0

  String getMessageFromErrorCode(String code) {
    switch (code) {
      case "email-already-in-use":
        return "Email already used. Go to login page.";

      case "wrong-password":
        return "Wrong email/password combination.";

      case "user-not-found":
        return "No user found with this email.";

      case "user-disabled":
        return "User disabled.";

      case "too-many-requests":
        return "Too many requests. Try again later.";

      case "operation-not-allowed":
        return "Server error, please try again later.";

      case "invalid-email":
        return "Email address is invalid.";

      default:
        return "Login failed. Please try again.";
    }
  }
 



  
}

// ignore: camel_case_types
class firestoreserveiceAuth{
final user = FirebaseAuth.instance.currentUser;

  Future<void> addUserData(String userName, String email) async {
    try {
      await FirebaseFirestore.instance.collection('newuser').doc(user!.uid).set(
        {'username': userName, 'email': email, 'uid': user!.uid},
      );
    } catch (e) {
      log(e.toString());
    }
  }
}