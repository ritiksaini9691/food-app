import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:restaurant/Screens/HomeScreen.dart';
import 'package:restaurant/Services/CartService.dart';
import 'package:restaurant/Services/FavouriteService.dart';
import 'package:restaurant/Services/ProductService.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: FirebaseOptions(
      apiKey: "AIzaSyCpTLxyDZ9A76BtDPpFSMCYy6GAt3gntgg",
      appId: "1:566754540711:android:f1987700101a0a55f3ef82",
      messagingSenderId: "566754540711",
      projectId: "restaurant-bd4a8",
    ),
  );
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartService()),
        ChangeNotifierProvider(create: (_) => ProductService()),
        ChangeNotifierProvider(create: (_) => FavouriteService()),
      ],
      child: Wrapper(),
    ),
  );
}

class Wrapper extends StatefulWidget {
  const Wrapper({super.key});

  @override
  State<Wrapper> createState() => _WrapperState();
}

class _WrapperState extends State<Wrapper> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen()
    );
  }
}
