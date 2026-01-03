import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'pdf_screen.dart';
import 'checklist_screen.dart';
import '../data/app_data.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? selectedType;
  String? selectedPosition;
  String? selectedOtherPosition;

  Widget _buildPdfButton({
    required String title,
    required String path,
    required IconData icon,
    required List<Color> gradientColors,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => PdfScreen(title: title, path: path),
            ),
          );
        },
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: gradientColors,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: gradientColors[0].withValues(alpha: 0.3),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: Colors.white, size: 32),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: CupertinoColors.systemBackground,
        title: const Text(
          'Aircraft Checklist',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: CupertinoColors.label,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header Card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.blue[700]!, Colors.blue[500]!],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.withValues(alpha: 0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Icon(
                      CupertinoIcons.airplane,
                      size: 48,
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Welcome Ahmed',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Select your aircraft and position',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // PDF Buttons Section
              const Text(
                'Quick Access',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: CupertinoColors.label,
                ),
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  _buildPdfButton(
                    title: 'OMJ',
                    path: 'assets/pdfs/omj.pdf',
                    icon: CupertinoIcons.book_fill,
                    gradientColors: [Colors.purple[700]!, Colors.purple[500]!],
                  ),
                  const SizedBox(width: 12),
                  _buildPdfButton(
                    title: 'PA',
                    path: 'assets/pdfs/pa.pdf',
                    icon: CupertinoIcons.doc_text_fill,
                    gradientColors: [Colors.orange[700]!, Colors.orange[500]!],
                  ),
                  const SizedBox(width: 12),
                  _buildPdfButton(
                    title: 'Drill',
                    path: 'assets/pdfs/drill.pdf',
                    icon: CupertinoIcons.book_fill,
                    gradientColors: [Colors.teal[700]!, Colors.teal[500]!],
                  ),
                ],
              ),

              const SizedBox(height: 40),

              // Aircraft Selection Section
              const Text(
                'Aircraft Configuration',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: CupertinoColors.label,
                ),
              ),
              const SizedBox(height: 16),

              // TYPE Dropdown
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    labelText: 'Aircraft Type',
                    labelStyle: const TextStyle(
                      color: CupertinoColors.secondaryLabel,
                      fontWeight: FontWeight.w500,
                    ),
                    prefixIcon: Icon(
                      CupertinoIcons.airplane,
                      color: Colors.blue[700],
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                  ),
                  initialValue: selectedType,
                  items: aircraftData.keys
                      .map(
                        (type) => DropdownMenuItem(
                          value: type,
                          child: Text(
                            type,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (val) {
                    setState(() {
                      selectedType = val;
                      selectedPosition = null;
                      selectedOtherPosition = null;
                    });
                  },
                ),
              ),

              const SizedBox(height: 16),

              // POSITION Dropdown
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    labelText: 'Position',
                    labelStyle: const TextStyle(
                      color: CupertinoColors.secondaryLabel,
                      fontWeight: FontWeight.w500,
                    ),
                    prefixIcon: Icon(
                      CupertinoIcons.location_solid,
                      color: Colors.green[700],
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                  ),
                  initialValue: selectedPosition,
                  items: selectedType == null
                      ? []
                      : aircraftData[selectedType]!
                            .map(
                              (pos) => DropdownMenuItem(
                                value: pos,
                                child: Row(
                                  children: [
                                    Text(
                                      pos,
                                      style: TextStyle(
                                        color: restrictedPositions.contains(pos)
                                            ? Colors.red[700]
                                            : CupertinoColors.label,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 16,
                                      ),
                                    ),
                                    if (restrictedPositions.contains(pos)) ...[
                                      const SizedBox(width: 8),
                                      Icon(
                                        CupertinoIcons
                                            .exclamationmark_triangle_fill,
                                        color: Colors.red[700],
                                        size: 20,
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            )
                            .toList(),
                  onChanged: (val) {
                    setState(() => selectedPosition = val);
                  },
                ),
              ),

              const SizedBox(height: 16),

              // TAKE OTHER POSITION Dropdown
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    labelText: 'Take other position',
                    labelStyle: const TextStyle(
                      color: CupertinoColors.secondaryLabel,
                      fontWeight: FontWeight.w500,
                    ),
                    prefixIcon: Icon(
                      CupertinoIcons.person_2_fill,
                      color: Colors.indigo[700],
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                  ),
                  initialValue: selectedOtherPosition,
                  items: selectedType == null
                      ? []
                      : aircraftData[selectedType]!
                            .map(
                              (pos) => DropdownMenuItem(
                                value: pos,
                                child: Row(
                                  children: [
                                    Text(
                                      pos,
                                      style: TextStyle(
                                        color: restrictedPositions.contains(pos)
                                            ? Colors.red[700]
                                            : CupertinoColors.label,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 16,
                                      ),
                                    ),
                                    if (restrictedPositions.contains(pos)) ...[
                                      const SizedBox(width: 8),
                                      Icon(
                                        CupertinoIcons
                                            .exclamationmark_triangle_fill,
                                        color: Colors.red[700],
                                        size: 20,
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            )
                            .toList(),
                  onChanged: (val) {
                    setState(() => selectedOtherPosition = val);
                  },
                ),
              ),

              const SizedBox(height: 40),

              // Continue Button
              Container(
                height: 54,
                decoration: BoxDecoration(
                  gradient: selectedType != null && selectedPosition != null
                      ? LinearGradient(
                          colors: [Colors.green[700]!, Colors.green[500]!],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        )
                      : null,
                  color: selectedType == null || selectedPosition == null
                      ? Colors.grey[300]
                      : null,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: selectedType != null && selectedPosition != null
                      ? [
                          BoxShadow(
                            color: Colors.green.withValues(alpha: 0.3),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ]
                      : null,
                ),
                child: ElevatedButton(
                  onPressed: selectedType != null && selectedPosition != null
                      ? () {
                          if (restrictedPositions.contains(selectedPosition)) {
                            showDialog(
                              context: context,
                              builder: (_) => Dialog(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(24),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(16),
                                        decoration: BoxDecoration(
                                          color: Colors.red.withValues(
                                            alpha: 0.1,
                                          ),
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(
                                          CupertinoIcons
                                              .exclamationmark_triangle_fill,
                                          size: 48,
                                          color: Colors.red[700],
                                        ),
                                      ),
                                      const SizedBox(height: 20),
                                      const Text(
                                        'Warning',
                                        style: TextStyle(
                                          fontSize: 22,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      const Text(
                                        'You are not in the correct location.',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.grey,
                                        ),
                                      ),
                                      const SizedBox(height: 24),
                                      ElevatedButton(
                                        onPressed: () => Navigator.pop(context),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.red[700],
                                          foregroundColor: Colors.white,
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 32,
                                            vertical: 12,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                          ),
                                        ),
                                        child: const Text('OK'),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          } else {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ChecklistScreen(
                                  type: selectedType!,
                                  position: selectedPosition!,
                                ),
                              ),
                            );
                          }
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    foregroundColor: Colors.white,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    disabledBackgroundColor: Colors.transparent,
                    disabledForegroundColor: Colors.grey[600],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Continue',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        CupertinoIcons.arrow_right,
                        color: selectedType != null && selectedPosition != null
                            ? Colors.white
                            : Colors.grey[600],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
