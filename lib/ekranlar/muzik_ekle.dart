import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:file_picker/file_picker.dart';

class MuzikEkle extends StatefulWidget {
  const MuzikEkle({super.key});

  @override
  State<MuzikEkle> createState() => _MuzikEkleState();
}

class _MuzikEkleState extends State<MuzikEkle> {
  String? _musicName;
  double _volume = 0.7;
  bool _loopMusic = false;

  Future<void> _pickMusic() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(type: FileType.audio);
    if (result != null) {
      setState(() => _musicName = result.files.single.name);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0F0F1A), Color(0xFF1A1A2E), Color(0xFF16213E)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.white.withOpacity(0.1)),
                        ),
                        child: const Icon(Icons.arrow_back_rounded, color: Colors.white, size: 22),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Text('Müzik Ekle', style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w700, color: Colors.white)),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      // Müzik seç
                      GestureDetector(
                        onTap: _pickMusic,
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(30),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.04),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: const Color(0xFFFF6D00).withOpacity(0.3), width: 1.5),
                          ),
                          child: Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(colors: [const Color(0xFFFF6D00).withOpacity(0.3), const Color(0xFFFF6D00).withOpacity(0.1)]),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(Icons.music_note_rounded, size: 50, color: _musicName != null ? const Color(0xFFFF6D00) : Colors.white30),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                _musicName ?? 'Müzik dosyası seçmek için tıkla',
                                style: GoogleFonts.poppins(fontSize: 14, color: _musicName != null ? Colors.white : Colors.white38),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),
                      // Ses seviyesi
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.04),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.white.withOpacity(0.08)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.volume_up_rounded, color: Color(0xFFFF6D00), size: 22),
                                const SizedBox(width: 10),
                                Text('Ses Seviyesi', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white)),
                                const Spacer(),
                                Text('${(_volume * 100).toInt()}%', style: GoogleFonts.poppins(fontSize: 14, color: const Color(0xFFFF6D00), fontWeight: FontWeight.w600)),
                              ],
                            ),
                            SliderTheme(
                              data: SliderThemeData(
                                trackHeight: 6,
                                thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
                                activeTrackColor: const Color(0xFFFF6D00),
                                inactiveTrackColor: const Color(0xFFFF6D00).withOpacity(0.2),
                                thumbColor: const Color(0xFFFF6D00),
                              ),
                              child: Slider(
                                value: _volume,
                                min: 0.0,
                                max: 1.0,
                                onChanged: (val) => setState(() => _volume = val),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      // Döngü
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.04),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.white.withOpacity(0.08)),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.repeat_rounded, color: Color(0xFFFF6D00), size: 22),
                            const SizedBox(width: 10),
                            Text('Müziği Döngüye Al', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white)),
                            const Spacer(),
                            Switch(
                              value: _loopMusic,
                              activeColor: const Color(0xFFFF6D00),
                              onChanged: (val) => setState(() => _loopMusic = val),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 30),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: _musicName != null
                              ? () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: const Text('✅ Müzik eklendi!'),
                                      backgroundColor: const Color(0xFFFF6D00),
                                      behavior: SnackBarBehavior.floating,
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                    ),
                                  );
                                }
                              : null,
                          icon: const Icon(Icons.check_rounded),
                          label: Text('Müziği Uygula', style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFF6D00),
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
