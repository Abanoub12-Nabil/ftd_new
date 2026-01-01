class ChecklistItem {
  final String title;
  final String image;
  final String description;
  bool checked;

  ChecklistItem({
    required this.title,
    required this.image,
    required this.description,
    this.checked = false,
  });
}
