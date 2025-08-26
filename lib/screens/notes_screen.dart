import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

// Clase para almacenar cada apunte
class Note {
  String title;
  String keywords;
  String notes;
  String summary;
  DateTime date;

  Note({
    required this.title,
    required this.keywords,
    required this.notes,
    required this.summary,
    required this.date,
  });
}

class _NotesScreenState extends State<NotesScreen> {
  List<Note> notesList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFEFEF),
      appBar: AppBar(
        title: Text(
          "Mis Apuntes",
          style: GoogleFonts.pressStart2p(fontSize: 16),
        ),
        backgroundColor: const Color(0xFF6C63FF),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: notesList.isEmpty
                  ? Center(
                child: Text(
                  "No tienes apuntes aún",
                  style: GoogleFonts.pressStart2p(
                    color: Colors.black54,
                    fontSize: 14,
                  ),
                ),
              )
                  : ListView.builder(
                itemCount: notesList.length,
                itemBuilder: (context, index) {
                  final note = notesList[index];
                  return Card(
                    elevation: 3,
                    shadowColor: Colors.black38,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      title: Text(
                        note.title,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                      subtitle: Text(
                        DateFormat('dd/MM/yyyy – HH:mm').format(note.date),
                        style: const TextStyle(fontSize: 12),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove_red_eye),
                            onPressed: () => _viewNoteDialog(note),
                          ),
                          IconButton(
                            icon: const Icon(Icons.edit),
                            onPressed: () =>
                                _openCornellTemplate(note: note),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () {
                              setState(() {
                                notesList.removeAt(index);
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () => _openCornellTemplate(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6C63FF),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Text(
                  "Nuevo Apunte",
                  style: GoogleFonts.pressStart2p(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // -----------------------------------------
  // Visualización mejorada de los apuntes
  // -----------------------------------------
  void _viewNoteDialog(Note note) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        insetPadding: const EdgeInsets.all(12),
        backgroundColor: Colors.transparent,
        child: Container(
          height: MediaQuery.of(context).size.height * 0.8,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Text(
                note.title,
                style: GoogleFonts.pressStart2p(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildSection(
                        title: "Palabras clave / Preguntas",
                        content: note.keywords,
                        color: Colors.yellow[100]!,
                      ),
                      const SizedBox(height: 12),
                      _buildSection(
                        title: "Apuntes",
                        content: note.notes,
                        color: Colors.blue[50]!,
                      ),
                      const SizedBox(height: 12),
                      _buildSection(
                        title: "Resumen",
                        content: note.summary,
                        color: Colors.green[50]!,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6C63FF),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Text(
                  "Cerrar",
                  style: GoogleFonts.pressStart2p(
                      color: Colors.white, fontSize: 14),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSection(
      {required String title, required String content, required Color color}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.pressStart2p(
            fontSize: 12,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.all(12),
          child: Text(
            content.isEmpty ? "No hay contenido" : content,
            style: const TextStyle(fontSize: 14, color: Colors.black87, height: 1.4),
          ),
        ),
      ],
    );
  }

  void _openCornellTemplate({Note? note}) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CornellTemplateScreen(
          onSave: (newNote) {
            setState(() {
              if (note != null) {
                int index = notesList.indexOf(note);
                notesList[index] = newNote;
              } else {
                notesList.add(newNote);
              }
            });
          },
          existingNote: note,
        ),
      ),
    );
  }
}

// --------------------
// Pantalla de plantilla Cornell mejorada
// --------------------
class CornellTemplateScreen extends StatefulWidget {
  final Function(Note) onSave;
  final Note? existingNote;

  const CornellTemplateScreen({super.key, required this.onSave, this.existingNote});

  @override
  State<CornellTemplateScreen> createState() => _CornellTemplateScreenState();
}

class _CornellTemplateScreenState extends State<CornellTemplateScreen> {
  late TextEditingController titleController;
  late TextEditingController keywordsController;
  late TextEditingController notesController;
  late TextEditingController summaryController;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.existingNote?.title ?? "");
    keywordsController = TextEditingController(text: widget.existingNote?.keywords ?? "");
    notesController = TextEditingController(text: widget.existingNote?.notes ?? "");
    summaryController = TextEditingController(text: widget.existingNote?.summary ?? "");
  }

  @override
  void dispose() {
    titleController.dispose();
    keywordsController.dispose();
    notesController.dispose();
    summaryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F0F0),
      appBar: AppBar(
        title: Text(
          widget.existingNote == null ? "Nuevo Apunte" : "Editar Apunte",
          style: GoogleFonts.pressStart2p(fontSize: 14),
        ),
        backgroundColor: const Color(0xFF6C63FF),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                hintText: "Título del apunte",
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                prefixIcon: const Icon(Icons.note_add, color: Color(0xFF6C63FF)),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          "Palabras clave / Preguntas",
                          style: GoogleFonts.pressStart2p(
                            color: Colors.black87,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Expanded(
                          child: Card(
                            color: Colors.yellow[100],
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 4,
                            shadowColor: Colors.black26,
                            child: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: TextField(
                                controller: keywordsController,
                                expands: true,
                                maxLines: null,
                                decoration: const InputDecoration(
                                  border: InputBorder.none,
                                  hintText: "Escribe palabras clave...",
                                ),
                                style: const TextStyle(fontSize: 14),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    flex: 5,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          "Apuntes",
                          style: GoogleFonts.pressStart2p(
                            color: Colors.black87,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Expanded(
                          child: Card(
                            color: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 4,
                            shadowColor: Colors.black26,
                            child: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: TextField(
                                controller: notesController,
                                expands: true,
                                maxLines: null,
                                decoration: const InputDecoration(
                                  border: InputBorder.none,
                                  hintText: "Escribe tus apuntes...",
                                ),
                                style: const TextStyle(fontSize: 14),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  "Resumen",
                  style: GoogleFonts.pressStart2p(
                    color: Colors.black87,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 8),
                Card(
                  color: Colors.grey[200],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 4,
                  shadowColor: Colors.black26,
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: TextField(
                      controller: summaryController,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: "Escribe un resumen...",
                      ),
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  final newNote = Note(
                    title: titleController.text.isEmpty
                        ? "Apunte ${DateTime.now()}"
                        : titleController.text,
                    keywords: keywordsController.text,
                    notes: notesController.text,
                    summary: summaryController.text,
                    date: DateTime.now(),
                  );
                  widget.onSave(newNote);
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6C63FF),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 5,
                ),
                child: Text(
                  widget.existingNote == null ? "Guardar Apunte" : "Actualizar Apunte",
                  style: GoogleFonts.pressStart2p(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
