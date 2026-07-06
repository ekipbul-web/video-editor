import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HizAyari extends StatefulWidget {
  const HizAyari({super.key});

  @override
  State<HizAyari> createState() => _HizAyariState();
}

class _HizAyariState extends State<HizAyari> {
  double _speed = 1.0;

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
                    Text('Hız Ayarı', style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w700, color: Colors.white)),
                  ],
                ),
              ),
              Expanded(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(30),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Hız göstergesi
                        Container(
                          width: 150,
                          height: 150,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                const Color(0xFFE91E63).withOpacity(0.3),
                                const Color(0xFFE91E63).withOpacity(0.1),
                              ],
                            ),
                            shape: BoxShape.circle,
                            border: Border.all(color: const Color(0xFFE91E63).withOpacity(0.5), width: 3),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFFE91E63).withOpacity(0.3),
                                blurRadius: 30,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '${_speed.toStringAsFixed(1)}x',
                                style: GoogleFonts.poppins(fontSize: 40, fontWeight: FontWeight.w800, color: Colors.white),
                              ),
                              Text(
                                _speed < 0.5 ? 'Ağır Çekim' : _speed > 1.5 ? 'Hızlı Çekim' : _speed == 1.0 ? 'Normal' : 'Özel',
                                style: GoogleFonts.poppins(fontSize: 13, color: const Color(0xFFE91E63)),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 40),
                        // Hız butonları
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _buildSpeedButton(0.25, '0.25x'),
                            const SizedBox(width: 10),
                            _buildSpeedButton(0.5, '0.5x'),
                            const SizedBox(width: 10),
                            _buildSpeedButton(1.0, '1x'),
                            const SizedBox(width: 10),
                            _buildSpeedButton(1.5, '1.5x'),
                            const SizedBox(width: 10),
                            _buildSpeedButton(2.0, '2x'),
                          ],
                        ),
                        const SizedBox(height: 30),
                        // Slider
                        Text('İnce Ayar', style: GoogleFonts.poppins(fontSize: 12, color: Colors.white38)),
                        const SizedBox(height: 10),
                        SliderTheme(
                          data: SliderThemeData(
                            trackHeight: 8,
                            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12),
                            activeTrackColor: const Color(0xFFE91E63),
                            inactiveTrackColor: const Color(0xFFE91E63).withOpacity(0.2),
                            thumbColor: const Color(0xFFE91E63),
                            overlayColor: const Color(0xFFE91E63).withOpacity(0.2),
                          ),
                          child: Slider(
                            value: _speed,
                            min: 0.1,
                            max: 3.0,
                            onChanged: (val) => setState(() => _speed = val),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('0.1x', style: GoogleFonts.poppins(fontSize: 11, color: Colors.white30)),
                            Text('3.0x', style: GoogleFonts.poppins(fontSize: 11, color: Colors.white30)),
                          ],
                        ),
                        const SizedBox(height: 30),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('✅ Hız ${_speed.toStringAsFixed(1)}x olarak ayarlandı!'),
                                  backgroundColor: const Color(0xFFE91E63),
                                  behavior: SnackBarBehavior.floating,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                ),
                              );
                            },
                            icon: const Icon(Icons.check_rounded),
                            label: Text('Hızı Uygula', style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFE91E63),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSpeedButton(double speed, String label) {
    final isSelected = _speed == speed;
    return GestureDetector(
      onTap: () => setState(() => _speed = speed),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          gradient: isSelected
              ? const LinearGradient(colors: [Color(0xFFE91E63), Color(0xFFC2185B)])
              : LinearGradient(colors: [Colors.white.withOpacity(0.05), Colors.white.withOpacity(0.02)]),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isSelected ? const Color(0xFFE91E63) : Colors.white.withOpacity(0.1)),
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            color: isSelected ? Colors.white : Colors.white60,
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}
