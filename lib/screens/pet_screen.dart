import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PetScreen extends StatefulWidget {
  final String initialPetImage;
  final String initialBackground;

  const PetScreen({
    super.key,
    required this.initialPetImage,
    required this.initialBackground,
  });

  @override
  State<PetScreen> createState() => _PetScreenState();
}

class _PetScreenState extends State<PetScreen> {
  String accessory = "Disfraz";
  String background = "";
  String petImage = "";
  String selectedAccessoryOption = "";

  final Map<String, List<String>> accessoryOptions = {
    "Disfraz": ["assets/disfraz1.png", "assets/disfraz2.png", "assets/disfraz3.png", "assets/disfraz4.png"],
    "Amuleto": ["assets/amuleto1.png", "assets/amuleto2.png", "assets/amuleto3.png", "assets/amuleto4.png"],
    "Fondo": ["assets/fondo.png", "assets/fondo2.png", "assets/fondo3.png", "assets/fondo4.png"],
  };

  @override
  void initState() {
    super.initState();
    petImage = widget.initialPetImage;
    background = widget.initialBackground;
    selectedAccessoryOption = petImage;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1E2C),
      appBar: AppBar(
        title: Text("Personaliza tu Mascota", style: GoogleFonts.pressStart2p(fontSize: 14)),
        backgroundColor: const Color(0xFF282A3A),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Previsualización
            SizedBox(
              height: 250,
              child: Center(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(background, width: double.infinity, height: 250, fit: BoxFit.cover),
                    ),
                    Image.asset(petImage, height: 200, width: 200),
                    Positioned(
                      top: 0,
                      child: Text(accessory, style: GoogleFonts.pressStart2p(color: Colors.white, fontSize: 14)),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            _buildSection(
              title: "Accesorios",
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _accessoryOption("Disfraz"),
                  _accessoryOption("Amuleto"),
                  _accessoryOption("Fondo"),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _buildSection(
              title: "Opciones de $accessory",
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: accessoryOptions[accessory]!.map((opt) => _dynamicAccessoryOption(opt)).toList(),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context, {"petImage": petImage, "background": background});
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6C63FF),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: Text("Guardar Cambios", style: GoogleFonts.pressStart2p(fontSize: 14, color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({required String title, required Widget child}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: GoogleFonts.pressStart2p(color: Colors.white70, fontSize: 12)),
        const SizedBox(height: 8),
        Card(
          color: const Color(0xFFF5F5F5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(padding: const EdgeInsets.all(12.0), child: child),
        ),
      ],
    );
  }

  Widget _accessoryOption(String acc) {
    return GestureDetector(
      onTap: () {
        setState(() {
          accessory = acc;
          selectedAccessoryOption = accessoryOptions[accessory]![0];
          if (accessory == "Fondo") background = selectedAccessoryOption;
          if (accessory == "Disfraz") petImage = selectedAccessoryOption;
        });
      },
      child: Container(
        width: 80,
        height: 60,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: accessory == acc ? Colors.blueAccent : Colors.grey[300],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(acc, textAlign: TextAlign.center, style: GoogleFonts.pressStart2p(color: accessory == acc ? Colors.white : Colors.black, fontSize: 10)),
      ),
    );
  }

  Widget _dynamicAccessoryOption(String option) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedAccessoryOption = option;
          if (accessory == "Fondo") background = option;
          if (accessory == "Disfraz") petImage = option;
        });
      },
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(option), fit: BoxFit.cover),
          borderRadius: BorderRadius.circular(8),
          border: selectedAccessoryOption == option ? Border.all(color: Colors.white, width: 3) : null,
        ),
      ),
    );
  }
}
