import 'package:firebase_auth/firebase_auth.dart';



class AuthFunctions {


  Future<void>signup(String name,String email, String password)async {

    FirebaseAuth.instance.createUserWithEmailAndPassword(email: email, password: password);


  }



  Future<void>login(String email, String password)async {
    UserCredential userCredential = await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    if(userCredential.user==null){
      print('login failed');
    }
    else{

      print('login success');
    }

    }

  }





