import 'package:flutter/material.dart';

class SpacedRepetitionScreen extends StatefulWidget {
  const SpacedRepetitionScreen({super.key});

  @override
  State<SpacedRepetitionScreen> createState() =>
      _SpacedRepetitionScreenState();
}

class _SpacedRepetitionScreenState extends State<SpacedRepetitionScreen> {
  int currentQuestionIndex = 0;
  int xp = 0;
  int coins = 0;
  bool showFeedback = false;
  bool isCorrect = false;
  bool quizCompleted = false;

  String? selectedTerm;
  String? selectedDefinition;

  final List<Map<String, dynamic>> questions = [
    {
      "type": "multiple_choice",
      "question": "¿Qué es Flutter?",
      "options": ["Framework", "Lenguaje", "IDE", "Sistema Operativo"],
      "answer": "Framework"
    },
    {
      "type": "fill_blank",
      "question": "El lenguaje principal de Flutter es _________.",
      "answer": "Dart"
    },
    {
      "type": "association",
      "terms": [
        "Flutter",
        "Dart",
        "Widget",
        "Stateful",
        "Stateless",
        "Hot Reload"
      ],
      "definitions": [
        "Framework de UI de Google",
        "Lenguaje usado en Flutter",
        "Bloques de construcción en Flutter",
        "Componente con estado mutable",
        "Componente inmutable",
        "Recarga rápida sin reiniciar app"
      ],
      "answers": {
        "Flutter": "Framework de UI de Google",
        "Dart": "Lenguaje usado en Flutter",
        "Widget": "Bloques de construcción en Flutter",
        "Stateful": "Componente con estado mutable",
        "Stateless": "Componente inmutable",
        "Hot Reload": "Recarga rápida sin reiniciar app",
      }
    }
  ];

  void _checkAnswer(String selected) {
    final currentQuestion = questions[currentQuestionIndex];
    if (currentQuestion["type"] == "multiple_choice") {
      setState(() {
        isCorrect = selected == currentQuestion["answer"];
        _handleResult();
      });
    }
  }

  void _checkFillBlank(String answer) {
    final currentQuestion = questions[currentQuestionIndex];
    setState(() {
      isCorrect =
          answer.trim().toLowerCase() == currentQuestion["answer"].toLowerCase();
      _handleResult();
    });
  }

  void _handleResult() {
    if (isCorrect) {
      xp += 10;
      coins += 5;
    }
    showFeedback = true;

    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        showFeedback = false;
        if (currentQuestionIndex < questions.length - 1) {
          currentQuestionIndex++;
        } else {
          quizCompleted = true;
        }
      });
    });
  }

  void _selectTerm(String term) {
    setState(() {
      selectedTerm = term;
      _checkAssociation();
    });
  }

  void _selectDefinition(String definition) {
    setState(() {
      selectedDefinition = definition;
      _checkAssociation();
    });
  }

  void _checkAssociation() {
    if (selectedTerm != null && selectedDefinition != null) {
      final currentQuestion = questions[currentQuestionIndex];
      final correctDefinition = currentQuestion["answers"][selectedTerm];

      if (selectedDefinition == correctDefinition) {
        // ✅ asociación correcta → eliminamos ambos
        setState(() {
          xp += 10;
          coins += 5;
          currentQuestion["terms"].remove(selectedTerm);
          currentQuestion["definitions"].remove(selectedDefinition);

          // Reiniciar selección
          selectedTerm = null;
          selectedDefinition = null;

          // Si ya no quedan términos → terminar
          if (currentQuestion["terms"].isEmpty) {
            quizCompleted = true;
          }
        });
      } else {
        // ❌ incorrecto
        setState(() {
          isCorrect = false;
          showFeedback = true;
        });

        Future.delayed(const Duration(seconds: 1), () {
          setState(() {
            showFeedback = false;
            selectedTerm = null;
            selectedDefinition = null;
          });
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (quizCompleted) {
      return Scaffold(
        backgroundColor: Colors.deepPurple[50],
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.emoji_events,
                  size: 80, color: Colors.amber.shade700),
              const SizedBox(height: 20),
              Text(
                "¡Felicidades! 🎉",
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "Completaste todas las preguntas\nXP: $xp | Monedas: $coins",
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.home),
                label: const Text("Volver al inicio"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              )
            ],
          ),
        ),
      );
    }

    final currentQuestion = questions[currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Spaced Repetition"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple.shade100, Colors.deepPurple.shade50],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // XP y monedas
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _statCard(Icons.star, "XP: $xp", Colors.amber),
                _statCard(Icons.monetization_on, "Coins: $coins", Colors.green),
              ],
            ),
            const SizedBox(height: 20),

            if (currentQuestion["type"] == "multiple_choice")
              _buildMultipleChoice(currentQuestion),
            if (currentQuestion["type"] == "fill_blank")
              _buildFillBlank(currentQuestion),
            if (currentQuestion["type"] == "association")
              _buildAssociation(currentQuestion),

            if (showFeedback)
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  isCorrect ? "¡Correcto! 🎉" : "❌ Incorrecto",
                  style: TextStyle(
                    color: isCorrect ? Colors.green : Colors.red,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// 🔹 Mejor diseño de los contadores XP y Monedas
  Widget _statCard(IconData icon, String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 6,
            offset: const Offset(2, 2),
          ),
        ],
        border: Border.all(color: color, width: 2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(width: 6),
          Text(
            text,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMultipleChoice(Map<String, dynamic> question) {
    return Expanded(
      child: Column(
        children: [
          Text(
            question["question"],
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 20),
          ...question["options"].map<Widget>((option) {
            return Card(
              child: ListTile(
                title: Text(option),
                onTap: () => _checkAnswer(option),
              ),
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildFillBlank(Map<String, dynamic> question) {
    final controller = TextEditingController();
    return Expanded(
      child: Column(
        children: [
          Text(
            question["question"],
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 20),
          TextField(
            controller: controller,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: "Tu respuesta",
            ),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () => _checkFillBlank(controller.text),
            child: const Text("Comprobar"),
          ),
        ],
      ),
    );
  }

  /// 🔹 Asociación (términos ↔ definiciones)
  Widget _buildAssociation(Map<String, dynamic> question) {
    return Expanded(
      child: Row(
        children: [
          // Lista de términos
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: question["terms"].map<Widget>((term) {
                final isSelected = term == selectedTerm;
                return GestureDetector(
                  onTap: () => _selectTerm(term),
                  child: Card(
                    color: isSelected ? Colors.blue.shade200 : Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Text(term,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(width: 10),
          // Lista de definiciones
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: question["definitions"].map<Widget>((definition) {
                final isSelected = definition == selectedDefinition;
                return GestureDetector(
                  onTap: () => _selectDefinition(definition),
                  child: Card(
                    color: isSelected ? Colors.orange.shade200 : Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Text(definition,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 12)),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
