import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Filtreler extends StatefulWidget {
  const Filtreler({super.key});

  @override
  State<Filtreler> createState() => _FiltrelerState();
}

class _FiltrelerState extends State<Filtreler> {
  String? _selectedFilter;

  final List<Map<String, dynamic>> _filters = [
    {'name': 'Normal', 'color': Colors.white, 'icon': Icons.camera_alt_rounded},
    {'name': 'Siyah Beyaz', 'color': Colors.grey, 'icon': Icons.filter_b_and_w_rounded},
    {'name': 'Sepya', 'color': Color(0xFFD4A574), 'icon': Icons.filter_vintage_rounded},
    {'name': 'Soğuk', 'color': Color(0xFF00B0FF), 'icon': Icons.ac_unit_rounded},
    {'name': 'Sıcak', 'color': Color(0xFFFF6D00), 'icon': Icons.wb_sunny_rounded},
    {'name': 'Dramatik', 'color': Color(0xFF6C63FF), 'icon': Icons.theater_comedy_rounded},
    {'name': 'Yeşil Ton', 'color': Color(0xFF00E676), 'icon': Icons.nature_rounded},
    {'name': 'Kırmızı Ton', 'color': Color(0xFFE91E63), 'icon': Icons.favorite_rounded},
  ];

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
                    Text('Filtreler', style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w700, color: Colors.white)),
                    const Spacer(),
                    if (_selectedFilter != null)
                      Text(_selectedFilter!, style: GoogleFonts.poppins(fontSize: 13, color: const Color(0xFF00B0FF))),
                  ],
                ),
              ),
              // Ön izleme
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                width: double.infinity,
                height: 180,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    colors: [
                      (_selectedFilter != null
                          ? _filters.firstWhere((f) => f['name'] == _selectedFilter)['color']
                          : Colors.grey[800])!.withOpacity(0.3),
                      Colors.white.withOpacity(0.05),
                    ],
                  ),
                  border: Border.all(color: Colors.white.withOpacity(0.1)),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.image_rounded,
                        size: 60,
                        color: _selectedFilter != null
                            ? _filters.firstWhere((f) => f['name'] == _selectedFilter)['color']
                            : Colors.white12,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        _selectedFilter ?? 'Filtre seçin',
                        style: GoogleFonts.poppins(fontSize: 16, color: Colors.white38),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Filtre listesi
              Expanded(
                child: GridView.count(
                  crossAxisCount: 4,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  children: _filters.map((filter) {
                    final isSelected = _selectedFilter == filter['name'];
                    return GestureDetector(
                      onTap: () => setState(() => _selectedFilter = filter['name']),
                      child: Container(
                        decoration: BoxDecoration(
                          color: isSelected ? filter['color'].withOpacity(0.2) : Colors.white.withOpacity(0.04),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: isSelected ? filter['color'] : Colors.white.withOpacity(0.08),
                            width: isSelected ? 2 : 1,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              filter['icon'],
                              size: 28,
                              color: isSelected ? filter['color'] : Colors.white38,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              filter['name'],
                              style: GoogleFonts.poppins(
                                fontSize: 10,
                                color: isSelected ? filter['color'] : Colors.white38,
                                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              // Uygula butonu
              if (_selectedFilter != null)
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('✅ $_selectedFilter filtresi uygulandı!'),
                            backgroundColor: const Color(0xFF00B0FF),
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                        );
                      },
                      icon: const Icon(Icons.check_rounded),
                      label: Text('Filtreyi Uygula', style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF00B0FF),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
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
}
