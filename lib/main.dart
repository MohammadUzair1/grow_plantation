import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grow_plantation3/controllers/auth_controller.dart';
import 'package:grow_plantation3/firebase_options.dart';
import 'package:grow_plantation3/view/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  Get.put(AuthController());

  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Grow Plantaion',
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
