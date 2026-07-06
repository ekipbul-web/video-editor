import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:file_picker/file_picker.dart';

class VideolariBirlestir extends StatefulWidget {
  const VideolariBirlestir({super.key});

  @override
  State<VideolariBirlestir> createState() => _VideolariBirlestirState();
}

class _VideolariBirlestirState extends State<VideolariBirlestir> {
  List<Map<String, String>> _selectedVideos = [];
  bool _isProcessing = false;

  Future<void> _pickVideos() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.video,
      allowMultiple: true,
    );
    if (result != null) {
      setState(() {
        _selectedVideos = result.files
            .where((f) => f.path != null)
            .map((f) => {'name': f.name, 'path': f.path!})
            .toList();
      });
    }
  }

  void _removeVideo(int index) {
    setState(() {
      _selectedVideos.removeAt(index);
    });
  }

  void _moveVideo(int oldIndex, int newIndex) {
    if (newIndex >= 0 && newIndex < _selectedVideos.length) {
      setState(() {
        final item = _selectedVideos.removeAt(oldIndex);
        _selectedVideos.insert(newIndex, item);
      });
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
              // Header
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
                    Text(
                      'Videoları Birleştir',
                      style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w700, color: Colors.white),
                    ),
                  ],
                ),
              ),

              // Video seç butonu
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: GestureDetector(
                  onTap: _pickVideos,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          const Color(0xFF00E676).withOpacity(0.2),
                          const Color(0xFF00E676).withOpacity(0.05),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: const Color(0xFF00E676).withOpacity(0.4),
                        width: 1.5,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: const Color(0xFF00E676).withOpacity(0.2),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.add_rounded, color: Color(0xFF00E676), size: 24),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Videoları Seç',
                          style: GoogleFonts.poppins(
                            color: const Color(0xFF00E676),
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Seçili video sayısı
              if (_selectedVideos.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      const Icon(Icons.videocam_rounded, color: Color(0xFF00E676), size: 18),
                      const SizedBox(width: 6),
                      Text(
                        '${_selectedVideos.length} video seçildi',
                        style: GoogleFonts.poppins(fontSize: 13, color: Colors.white38),
                      ),
                      const Spacer(),
                      if (_selectedVideos.length >= 2)
                        Text(
                          'Sürükle ve sırala',
                          style: GoogleFonts.poppins(fontSize: 11, color: Colors.white24),
                        ),
                    ],
                  ),
                ),

              const SizedBox(height: 8),

              // Video listesi
              Expanded(
                child: _selectedVideos.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(25),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.05),
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white.withOpacity(0.1)),
                              ),
                              child: const Icon(Icons.video_collection_rounded, size: 60, color: Colors.white24),
                            ),
                            const SizedBox(height: 20),
                            Text(
                              'En az 2 video seçmelisin',
                              style: GoogleFonts.poppins(fontSize: 14, color: Colors.white30),
                            ),
                          ],
                        ),
                      )
                    : ReorderableListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: _selectedVideos.length,
                        onReorder: _moveVideo,
                        proxyDecorator: (child, index, animation) {
                          return AnimatedBuilder(
                            animation: animation,
                            builder: (context, child) {
                              return Material(
                                elevation: 8,
                                color: Colors.transparent,
                                shadowColor: const Color(0xFF00E676).withOpacity(0.4),
                                borderRadius: BorderRadius.circular(16),
                                child: child,
                              );
                            },
                            child: child,
                          );
                        },
                        itemBuilder: (context, index) {
                          final video = _selectedVideos[index];
                          return Container(
                            key: ValueKey(video['path']),
                            margin: const EdgeInsets.only(bottom: 10),
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.04),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: Colors.white.withOpacity(0.08)),
                            ),
                            child: Row(
                              children: [
                                // Sıra numarası
                                Container(
                                  width: 36,
                                  height: 36,
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(colors: [Color(0xFF00E676), Color(0xFF00C853)]),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Center(
                                    child: Text(
                                      '${index + 1}',
                                      style: GoogleFonts.poppins(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 14),
                                // Video bilgisi
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        video['name']!,
                                        style: GoogleFonts.poppins(
                                          color: Colors.white,
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        'Sıra: ${index + 1}',
                                        style: GoogleFonts.poppins(fontSize: 10, color: Colors.white30),
                                      ),
                                    ],
                                  ),
                                ),
                                // Kaldır butonu
                                GestureDetector(
                                  onTap: () => _removeVideo(index),
                                  child: Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: Colors.red.withOpacity(0.15),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: const Icon(Icons.close_rounded, color: Colors.redAccent, size: 18),
                                  ),
                                ),
                                const SizedBox(width: 4),
                                // Sürükle ikonu
                                const Icon(Icons.drag_handle_rounded, color: Colors.white12, size: 22),
                              ],
                            ),
                          );
                        },
                      ),
              ),

              // Birleştir butonu
              if (_selectedVideos.length >= 2)
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _isProcessing
                          ? null
                          : () {
                              setState(() => _isProcessing = true);
                              Future.delayed(const Duration(seconds: 2), () {
                                setState(() => _isProcessing = false);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('✅ ${_selectedVideos.length} video birleştirildi! (Web demo)'),
                                    backgroundColor: const Color(0xFF00E676),
                                    behavior: SnackBarBehavior.floating,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                  ),
                                );
                              });
                            },
                      icon: _isProcessing
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                            )
                          : const Icon(Icons.merge_rounded),
                      label: Text(
                        _isProcessing ? 'Birleştiriliyor...' : '${_selectedVideos.length} Videoyu Birleştir',
                        style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF00E676),
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        elevation: 5,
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
