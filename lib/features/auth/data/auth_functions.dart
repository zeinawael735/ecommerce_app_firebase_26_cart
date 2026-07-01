import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthFunctions {
  Future<void> signup(String name, String email, String password) async {
    UserCredential? userCredential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: password);

    if (userCredential.user == null || userCredential.user == null) {
      print('signup failed');
      return;
    }

    FirebaseFirestore.instance.collection('users').doc(userCredential.user!.uid).set({
      'email': email,
    });

  }

  Future<void> login(String email, String password) async {
    UserCredential userCredential = await FirebaseAuth.instance
        .signInWithEmailAndPassword(email: email, password: password);
    if (userCredential.user == null) {
      print('login failed');
    } else {
      print('login success');
    }
  }
}
