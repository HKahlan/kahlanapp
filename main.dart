import 'package:flutter/material.dart';
import 'Devices.dart';
import 'ports.dart';

import 'About.dart';
import 'Speed.dart';
//import 'WiFi.dart';

// void main() {
//   runApp(SpeedTestscreen());
// }

//import 'package:flutter/material.dart';



void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fing Clone App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomeScreen(),
    );

  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0; // لتحديد الشاشة الحالية

  // قائمة الشاشات
  final List<Widget> _screens = const [
    DevicesScreen(),
    PortScannerScreen(),
   // WifiInfoScreen(),
    SpeedTestScreen(),
    AboutScreen(),
  ];

  @override

  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(

        currentIndex: _currentIndex, // الشاشة الحالية
        type: BottomNavigationBarType.fixed, // لعرض جميع العناصر
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _currentIndex = index; // تغيير الشاشة عند الضغط
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.devices),
            label: "Devices",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.portable_wifi_off),
            label: "Port Scan",
          ),
          BottomNavigationBarItem(

            icon: Icon(Icons.wifi),
            label: "Wi-Fi",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.speed),
            label: "Speed Test",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info),
            label: "About",
          ),
        ],
      ),
    );
  }
}

