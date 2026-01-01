import '../models/checklist_item.dart';

final checklistItems = [
  ChecklistItem(title: 'BCF', image: 'assets/images/bcf.jpeg', description: ''),
  ChecklistItem(title: 'BCF', image: 'assets/images/bcf.jpeg', description: ''),
  ChecklistItem(
    title: 'BCF',
    image: 'assets/images/bcf.jpeg',
    description: '.',
  ),
];

const aircraftData = {
  'A320': ['1L', '1R', '2R', '2L', '2RC', '2RA'],
};

// القائمة دي فيها كل الـ Positions الغير مسموح بيها
const restrictedPositions = [
  '2R', // ممكن تضيف أي عدد من Positions هنا
];
