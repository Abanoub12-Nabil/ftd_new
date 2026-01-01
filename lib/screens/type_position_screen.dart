import 'package:flutter/material.dart';
import '../data/app_data.dart';
import 'checklist_screen.dart';

class TypePositionScreen extends StatefulWidget {
  const TypePositionScreen({super.key});

  @override
  State<TypePositionScreen> createState() => _TypePositionScreenState();
}

class _TypePositionScreenState extends State<TypePositionScreen> {
  String? selectedType;
  String? selectedPosition;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Select Type & Position')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              hint: const Text('Select TYPE'),
              initialValue: selectedType,
              items: aircraftData.keys
                  .map(
                    (type) => DropdownMenuItem(value: type, child: Text(type)),
                  )
                  .toList(),
              onChanged: (val) {
                setState(() {
                  selectedType = val;
                  selectedPosition = null;
                });
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              hint: const Text('Select POSITION'),
              initialValue: selectedPosition,
              items: selectedType == null
                  ? []
                  : aircraftData[selectedType]!
                        .map(
                          (pos) =>
                              DropdownMenuItem(value: pos, child: Text(pos)),
                        )
                        .toList(),
              onChanged: (val) {
                setState(() => selectedPosition = val);
              },
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: selectedType != null && selectedPosition != null
                  ? () {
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
                  : null,
              child: const Text('Continue'),
            ),
          ],
        ),
      ),
    );
  }
}
