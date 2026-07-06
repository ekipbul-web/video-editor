import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Hakkimda extends StatelessWidget {
  const Hakkimda({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF0F0F1A),
              Color(0xFF1A1A2E),
              Color(0xFF16213E),
            ],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              // Dekoratif daireler
              Positioned(
                top: -80,
                right: -60,
                child: Container(
                  width: 250,
                  height: 250,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        const Color(0xFF6C63FF).withOpacity(0.12),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: -40,
                left: -40,
                child: Container(
                  width: 180,
                  height: 180,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        const Color(0xFFE91E63).withOpacity(0.08),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),

              // Ana içerik
              Column(
                children: [
                  // Header
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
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
                        const SizedBox(width: 16),
                        Text(
                          'Hakkımızda',
                          style: GoogleFonts.poppins(
                            fontSize: 26,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  // İçerik
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          // Logo
                          Center(
                            child: Container(
                              width: 90,
                              height: 90,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [Color(0xFF6C63FF), Color(0xFFE91E63)],
                                ),
                                borderRadius: BorderRadius.circular(22),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF6C63FF).withOpacity(0.5),
                                    blurRadius: 35,
                                    offset: const Offset(0, 12),
                                  ),
                                ],
                              ),
                              child: const Icon(Icons.movie_creation_rounded, size: 44, color: Colors.white),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Video Editor Pro',
                            style: GoogleFonts.poppins(
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFFE91E63)]),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              'v1.0.0',
                              style: GoogleFonts.poppins(fontSize: 11, color: Colors.white, fontWeight: FontWeight.w500),
                            ),
                          ),
                          const SizedBox(height: 30),

                          // Geliştirici Kartı
                          _buildCard(
                            icon: Icons.person_rounded,
                            title: 'Geliştirici',
                            content: 'Bu uygulama TuncaySkay tarafından geliştirilmiştir.\nTüm hakları saklıdır © 2024',
                            gradient: [const Color(0xFF6C63FF), const Color(0xFF4834DF)],
                          ),

                          // Kullanım Şartları
                          _buildCard(
                            icon: Icons.description_rounded,
                            title: 'Kullanım Şartları',
                            content: 'Bu siteyi kullanarak hizmet şartlarımızı ve gizlilik politikamızı kabul etmiş olursunuz. Uygulama içerisindeki tüm özellikler kişisel kullanım içindir.',
                            gradient: [const Color(0xFF00B0FF), const Color(0xFF0091EA)],
                          ),

                          // Telif Hakkı
                          _buildCard(
                            icon: Icons.copyright_rounded,
                            title: 'Telif Hakkı',
                            content: 'Herhangi bir telif hakkı ihlali, içerik kaldırma talebi veya yasal konular için bizimle iletişime geçebilirsiniz.\n\nEn kısa sürede dönüş yapılacaktır.',
                            gradient: [const Color(0xFFFF6D00), const Color(0xFFE65100)],
                          ),

                          // İletişim Kartı
                          Container(
                            width: double.infinity,
                            margin: const EdgeInsets.only(bottom: 14),
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.05),
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(color: Colors.white.withOpacity(0.1)),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(9),
                                      decoration: BoxDecoration(
                                        gradient: const LinearGradient(colors: [Color(0xFFE91E63), Color(0xFFC2185B)]),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: const Icon(Icons.email_rounded, size: 22, color: Colors.white),
                                    ),
                                    const SizedBox(width: 14),
                                    Text(
                                      'İletişim',
                                      style: GoogleFonts.poppins(
                                        fontSize: 17,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.05),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(color: Colors.white.withOpacity(0.08)),
                                  ),
                                  child: Column(
                                    children: [
                                      _buildContactRow(Icons.email_outlined, 'marketplace.officialsite@gmail.com'),
                                      const SizedBox(height: 12),
                                      _buildContactRow(Icons.info_outline, 'Telif hakkı talepleri için mail atınız'),
                                      const SizedBox(height: 12),
                                      _buildContactRow(Icons.access_time_rounded, '24-48 saat içinde dönüş'),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Alt bilgi
                          Padding(
                            padding: const EdgeInsets.only(top: 10, bottom: 30),
                            child: Column(
                              children: [
                                Text(
                                  'Video Editor Pro - TuncaySkay',
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    color: Colors.white38,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'Her hakkı saklıdır © 2024',
                                  style: GoogleFonts.poppins(
                                    fontSize: 11,
                                    color: Colors.white24,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCard({
    required IconData icon,
    required String title,
    required String content,
    required List<Color> gradient,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: gradient),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, size: 22, color: Colors.white),
              ),
              const SizedBox(width: 14),
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            content,
            style: GoogleFonts.poppins(
              fontSize: 13.5,
              color: Colors.white60,
              height: 1.7,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactRow(IconData icon, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: const Color(0xFF6C63FF)),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: Colors.white54,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }
}
