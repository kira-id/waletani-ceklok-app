import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:permission_handler/permission_handler.dart';
import 'firebase_options.dart';

import 'theme.dart';
import 'screens/home_screen.dart';
import 'screens/rbw_detail_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // bool isGranted = await Permission.a.isGranted;
  // if (!isGranted) {
  //   print("Permission not granted!");
  // }

  if (await Permission.location.isPermanentlyDenied) {
    openAppSettings();
  }

  runApp(WaletaniApp());
}

class WaletaniApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Waletani',
      theme: WaletaniTheme.theme,
      initialRoute: '/',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/':
            return MaterialPageRoute(builder: (_) => HomeScreen());
          case '/rbwDetail':
            final args = settings.arguments as Map<String, dynamic>;
            return MaterialPageRoute(
                builder: (_) => RbwDetailScreen(rbw: args['rbw']));
          case '/cameraChart':
            final args = settings.arguments as Map<String, dynamic>;
            return MaterialPageRoute(
              builder: (_) => Scaffold(
                appBar: AppBar(
                  title: Text('${args['camera'].name} Chart'),
                ),
                body: Center(
                  child: Text('Detailed chart for ${args['camera'].name}',
                      style: Theme.of(context).textTheme.bodyLarge),
                ),
              ),
            );
          default:
            return null;
        }
      },
    );
  }
}
