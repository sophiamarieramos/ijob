import 'dart:io';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:ijob_clone_app_ramos/LoginPage/login_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final Future<FirebaseApp> _initialization = Platform.isAndroid
      ? Firebase.initializeApp(
          options: const FirebaseOptions(
            apiKey: 'AIzaSyBElLanqz0CkzCEZlrCypt8M1-dRvEZxr8',
            appId: '1:754919342446:android:a18a460eb859174e7b417f',
            messagingSenderId: '754919342446',
            projectId: 'ijob-clone-app-f57be',
            storageBucket: 'ijob-clone-app-f57be.firebasestorage.app',
          ),
        )
      : Firebase.initializeApp();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _initialization,
      builder: (context, snapshot) {
        // While waiting for Firebase initialization
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const MaterialApp(
            home: Scaffold(
              body: Center(
                child: Text(
                  'iJob clone app is being initialized',
                  style: TextStyle(
                    color: Colors.cyan,
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Signatra',
                  ),
                ),
              ),
            ),
          );
        }
        // If an error occurs
        else if (snapshot.hasError) {
          return const MaterialApp(
            home: Scaffold(
              body: Center(
                child: Text(
                  'Ayaw ko mag-run',
                  style: TextStyle(
                    color: Colors.cyan,
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Signatra',
                  ),
                ),
              ),
            ),
          );
        }

        // When Firebase is successfully initialized
        return MaterialApp(home: Login());
      },
    );
  }
}
