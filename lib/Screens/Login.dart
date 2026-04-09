import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:restaurant/Screens/HomeScreen.dart';
import 'package:restaurant/Screens/LoginScreen.dart';
import 'package:restaurant/Screens/SendVeri.dart';
import 'package:restaurant/Screens/UserScreen.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.hasData)
        {
          User user=snapshot.data!;
          if(user.emailVerified)
            {
              return UserScreen();
            }
          else
            {
              return SendVeri();
            }
        }
        else if (snapshot.hasError)
        {
          print("hasError");
          return HomeScreen();
        }
        else {
          print("elsePart");
          return LoginScreen();
        }
      },
    );
  }
}
