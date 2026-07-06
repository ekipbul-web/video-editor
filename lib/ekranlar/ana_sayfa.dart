import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'video_sec.dart';
import 'videolari_birlestir.dart';
import 'projelerim.dart';
import 'hakkimda.dart';
import 'muzik_ekle.dart';
import 'hiz_ayari.dart';
import 'filtreler.dart';
import 'metin_ekle.dart';

class AnaSayfa extends StatelessWidget {
  const AnaSayfa({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0F0F1A),
              Color(0xFF1A1A2E),
              Color(0xFF16213E),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Video', style: GoogleFonts.poppins(fontSize: 34, fontWeight: FontWeight.w800, color: Colors.white, height: 1.1)),
                        Text('Editor Pro', style: GoogleFonts.poppins(fontSize: 34, fontWeight: FontWeight.w200, color: Colors.white70, height: 1.1)),
                      ],
                    ),
                    Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(colors: [const Color(0xFF6C63FF).withOpacity(0.3), const Color(0xFFE91E63).withOpacity(0.3)]),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: Colors.white.withOpacity(0.15)),
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.info_outline_rounded, color: Colors.white, size: 22),
                            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const Hakkimda())),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(colors: [const Color(0xFF6C63FF).withOpacity(0.3), const Color(0xFFE91E63).withOpacity(0.3)]),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: Colors.white.withOpacity(0.15)),
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.folder_open_rounded, color: Colors.white, size: 22),
                            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const Projelerim())),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text('Profesyonel video düzenleme araçları', style: GoogleFonts.poppins(fontSize: 13, color: Colors.white30)),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: GridView.count(
                    crossAxisCount: 2,
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    childAspectRatio: 1.05,
                    children: [
                      _buildToolCard(icon: Icons.content_cut_rounded, title: 'Video Kes', subtitle: 'Kırp ve böl', color: const Color(0xFF6C63FF), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const VideoSec()))),
                      _buildToolCard(icon: Icons.merge_rounded, title: 'Birleştir', subtitle: 'Videoları ekle', color: const Color(0xFF00E676), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const VideolariBirlestir()))),
                      _buildToolCard(icon: Icons.music_note_rounded, title: 'Müzik Ekle', subtitle: 'Arka plan sesi', color: const Color(0xFFFF6D00), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const MuzikEkle()))),
                      _buildToolCard(icon: Icons.speed_rounded, title: 'Hız Ayarı', subtitle: 'Yavaş / Hızlı', color: const Color(0xFFE91E63), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const HizAyari()))),
                      _buildToolCard(icon: Icons.auto_awesome_rounded, title: 'Filtreler', subtitle: 'Renk efektleri', color: const Color(0xFF00B0FF), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const Filtreler()))),
                      _buildToolCard(icon: Icons.text_fields_rounded, title: 'Metin Ekle', subtitle: 'Yazı ve başlık', color: const Color(0xFFFFEA00), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const MetinEkle()))),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Center(child: Text('TuncaySkay tarafından geliştirildi', style: GoogleFonts.poppins(color: Colors.white24, fontSize: 11))),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildToolCard({required IconData icon, required String title, required String subtitle, required Color color, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: color.withOpacity(0.25), width: 1.2),
          boxShadow: [BoxShadow(color: color.withOpacity(0.08), blurRadius: 20, offset: const Offset(0, 8))],
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(22),
          child: InkWell(
            borderRadius: BorderRadius.circular(22),
            onTap: onTap,
            splashColor: color.withOpacity(0.2),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [color.withOpacity(0.3), color.withOpacity(0.1)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                    shape: BoxShape.circle,
                    border: Border.all(color: color.withOpacity(0.4), width: 1),
                  ),
                  child: Icon(icon, size: 28, color: color),
                ),
                const SizedBox(height: 14),
                Text(title, style: GoogleFonts.poppins(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(subtitle, style: GoogleFonts.poppins(color: Colors.white38, fontSize: 11)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
