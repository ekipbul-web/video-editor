import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MetinEkle extends StatefulWidget {
  const MetinEkle({super.key});

  @override
  State<MetinEkle> createState() => _MetinEkleState();
}

class _MetinEkleState extends State<MetinEkle> {
  final TextEditingController _textController = TextEditingController();
  String _fontFamily = 'Poppins';
  double _fontSize = 24;
  Color _textColor = Colors.white;
  String _alignment = 'center';

  final List<String> _fonts = ['Poppins', 'Courier', 'Times New Roman', 'Arial'];
  final List<Color> _colors = [Colors.white, Colors.red, Colors.blue, Colors.green, Colors.yellow, Colors.orange, Colors.purple, Colors.pink];

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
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
                    Text('Metin Ekle', style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w700, color: Colors.white)),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      // Metin ön izleme
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(30),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.04),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.white.withOpacity(0.1)),
                        ),
                        child: Text(
                          _textController.text.isEmpty ? 'Metniniz burada görünecek' : _textController.text,
                          style: TextStyle(
                            fontFamily: _fontFamily,
                            fontSize: _fontSize,
                            color: _textColor,
                            fontWeight: FontWeight.w600,
                          ),
                          textAlign: _alignment == 'left' ? TextAlign.left : _alignment == 'right' ? TextAlign.right : TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 20),
                      // Metin girişi
                      TextField(
                        controller: _textController,
                        onChanged: (_) => setState(() {}),
                        style: GoogleFonts.poppins(color: Colors.white),
                        decoration: InputDecoration(
                          hintText: 'Metninizi yazın...',
                          hintStyle: GoogleFonts.poppins(color: Colors.white30),
                          filled: true,
                          fillColor: Colors.white.withOpacity(0.05),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide.none,
                          ),
                          prefixIcon: const Icon(Icons.text_fields_rounded, color: Color(0xFFFFEA00)),
                        ),
                        maxLines: 3,
                      ),
                      const SizedBox(height: 24),
                      // Font seçimi
                      Text('Font', style: GoogleFonts.poppins(fontSize: 13, color: Colors.white38)),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        children: _fonts.map((font) {
                          final isSelected = _fontFamily == font;
                          return GestureDetector(
                            onTap: () => setState(() => _fontFamily = font),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                              decoration: BoxDecoration(
                                color: isSelected ? const Color(0xFFFFEA00).withOpacity(0.2) : Colors.white.withOpacity(0.05),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: isSelected ? const Color(0xFFFFEA00) : Colors.white.withOpacity(0.1)),
                              ),
                              child: Text(font, style: GoogleFonts.poppins(fontSize: 12, color: isSelected ? const Color(0xFFFFEA00) : Colors.white60)),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 20),
                      // Boyut
                      Text('Boyut: ${_fontSize.toInt()}', style: GoogleFonts.poppins(fontSize: 13, color: Colors.white38)),
                      SliderTheme(
                        data: SliderThemeData(
                          trackHeight: 6,
                          activeTrackColor: const Color(0xFFFFEA00),
                          inactiveTrackColor: const Color(0xFFFFEA00).withOpacity(0.2),
                          thumbColor: const Color(0xFFFFEA00),
                        ),
                        child: Slider(
                          value: _fontSize,
                          min: 12,
                          max: 60,
                          onChanged: (val) => setState(() => _fontSize = val),
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Renk seçimi
                      Text('Renk', style: GoogleFonts.poppins(fontSize: 13, color: Colors.white38)),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 10,
                        children: _colors.map((color) {
                          final isSelected = _textColor == color;
                          return GestureDetector(
                            onTap: () => setState(() => _textColor = color),
                            child: Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: color,
                                shape: BoxShape.circle,
                                border: Border.all(color: isSelected ? const Color(0xFFFFEA00) : Colors.transparent, width: 3),
                                boxShadow: isSelected ? [BoxShadow(color: color.withOpacity(0.5), blurRadius: 10)] : [],
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 20),
                      // Hizalama
                      Text('Hizalama', style: GoogleFonts.poppins(fontSize: 13, color: Colors.white38)),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildAlignButton(Icons.format_align_left_rounded, 'left'),
                          const SizedBox(width: 8),
                          _buildAlignButton(Icons.format_align_center_rounded, 'center'),
                          const SizedBox(width: 8),
                          _buildAlignButton(Icons.format_align_right_rounded, 'right'),
                        ],
                      ),
                      const SizedBox(height: 30),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: _textController.text.isNotEmpty
                              ? () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: const Text('✅ Metin eklendi!'),
                                      backgroundColor: const Color(0xFFFFEA00),
                                      behavior: SnackBarBehavior.floating,
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                    ),
                                  );
                                }
                              : null,
                          icon: const Icon(Icons.check_rounded),
                          label: Text('Metni Ekle', style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFFEA00),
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

  Widget _buildAlignButton(IconData icon, String align) {
    final isSelected = _alignment == align;
    return GestureDetector(
      onTap: () => setState(() => _alignment = align),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFFEA00).withOpacity(0.2) : Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: isSelected ? const Color(0xFFFFEA00) : Colors.white.withOpacity(0.1)),
        ),
        child: Icon(icon, color: isSelected ? const Color(0xFFFFEA00) : Colors.white38, size: 22),
      ),
    );
  }
}
