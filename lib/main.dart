import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  runApp(const StudyArenaApp());
}

class StudyArenaApp extends StatefulWidget {
  const StudyArenaApp({super.key});

  @override
  State<StudyArenaApp> createState() => _StudyArenaAppState();
}

class _StudyArenaAppState extends State<StudyArenaApp> {
  int _selectedIndex = 0;

  // Datos compartidos de la mascota
  String petImage = "assets/pet_happy.png";
  String background = "assets/fondo.png";

  late List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      HomeScreen(
        petImage: petImage,
        background: background,
        onPetChanged: (newPetImage, newBackground) {
          setState(() {
            petImage = newPetImage;
            background = newBackground;
          });
        },
      ),
      const ProfileScreen(),
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Study Arena',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Scaffold(
        body: _screens[_selectedIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: "Perfil",
            ),
          ],
        ),
      ),
    );
  }
}
