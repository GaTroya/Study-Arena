import 'package:flutter/material.dart';
import '../screens/notes_screen.dart';
import '../screens/spaced_repetition_screen.dart';
import '../widgets/exp_circle.dart';
import 'package:google_fonts/google_fonts.dart';
import '../screens/pet_screen.dart';
import '../screens/settings_screen.dart';
import '../screens/notifications_screen.dart';

class HomeScreen extends StatefulWidget {
  final String petImage;
  final String background;
  final Function(String newPetImage, String newBackground) onPetChanged;

  const HomeScreen({
    super.key,
    required this.petImage,
    required this.background,
    required this.onPetChanged,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late String petImage;
  late String background;
  double fireX = 200;
  double fireY = 500;

  @override
  void initState() {
    super.initState();
    petImage = widget.petImage;
    background = widget.background;
  }

  Map<String, dynamic> getMascotaSegunRacha(int dias) {
    return {"img": petImage, "dias": dias};
  }

  void _irAPersonalizarMascota() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PetScreen(
          initialPetImage: petImage,
          initialBackground: background,
        ),
      ),
    );

    if (result != null) {
      setState(() {
        petImage = result["petImage"];
        background = result["background"];
      });
      widget.onPetChanged(result["petImage"], result["background"]);
    }
  }

  @override
  Widget build(BuildContext context) {
    int diasRacha = 10; // ejemplo de racha
    final mascota = getMascotaSegunRacha(diasRacha);

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            // Fondo
            Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(background),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // Column principal
            Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.only(top: 15, left: 10, right: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "StudyArena",
                        style: GoogleFonts.pressStart2p(
                          fontSize: 25,
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                        ),
                      ),
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => const NotificationsScreen()),
                              );
                            },
                            child: const Icon(Icons.notifications,
                                color: Colors.white, size: 28),
                          ),
                          const SizedBox(width: 16),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => const SettingsScreen()),
                              );
                            },
                            child:
                            const Icon(Icons.settings, color: Colors.white, size: 28),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                // Apuntes + XP
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const NotesScreen()),
                          );
                        },
                        child: Card(
                          margin: EdgeInsets.zero,
                          color: Colors.white,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.horizontal(
                              right: Radius.circular(20),
                              left: Radius.zero,
                            ),
                          ),
                          child: const Padding(
                            padding: EdgeInsets.symmetric(vertical: 55, horizontal: 10),
                            child: Text(
                              "📓 Apuntes Cornell",
                              style: TextStyle(
                                fontSize: 25,
                                fontWeight: FontWeight.w700,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    SizedBox(
                      width: 140,
                      height: 140,
                      child: ExpCircle(
                        nivel: 3,
                        expActual: 75,
                        expMax: 100,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Mascota
                Expanded(
                  child: Center(
                    child: GestureDetector(
                      onTap: _irAPersonalizarMascota,
                      child: Image.asset(
                        petImage,
                        height: 600,
                        width: 600,
                      ),
                    ),
                  ),
                ),

                // Trivia diaria
                Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Center(
                    child: SizedBox(
                      width: 400,
                      height: 100,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const SpacedRepetitionScreen()),
                          );
                        },
                        child: Card(
                          color: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Center(
                            child: Text(
                              " Trivia 🧠 Diaria",
                              style: TextStyle(
                                fontSize: 40,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // Llama animada draggable con GIFs
            Positioned(
              left: fireX,
              top: fireY,
              child: Draggable(
                feedback: FireFlameWidget(dias: mascota["dias"]),
                childWhenDragging: Container(),
                onDragEnd: (details) {
                  setState(() {
                    fireX = details.offset.dx;
                    fireY = details.offset.dy - MediaQuery.of(context).padding.top;
                  });
                },
                child: FireFlameWidget(dias: mascota["dias"]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------
// Widget de llama con 3 GIFs según días de racha y número coloreado
// ---------------------
class FireFlameWidget extends StatelessWidget {
  final int dias;
  const FireFlameWidget({super.key, required this.dias});

  @override
  Widget build(BuildContext context) {
    String gifPath;
    Color textColor;

    if (dias < 3) {
      gifPath = "assets/red.gif";       // 1 a 3 días
      textColor = Colors.black;
    } else if (dias < 5) {
      gifPath = "assets/purple.gif";    // 3 a 5 días
      textColor = Colors.black;
    } else {
      gifPath = "assets/blue.gif";      // 5 días en adelante
      textColor = Colors.black;
    }

    return SizedBox(
      width: 80,
      height: 140,
      child: Stack(
        children: [
          Image.asset(
            gifPath,
            width: 80,
            height: 140,
            fit: BoxFit.contain,
          ),
          Positioned(
            top: 98, // ajusta este valor para centrar el número mejor
            left: 5,
            right: 0,
            child: Center(
              child: Text(
                "$dias",
                style: GoogleFonts.pressStart2p(
                  color: textColor,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
