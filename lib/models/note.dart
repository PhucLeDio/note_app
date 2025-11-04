class Note {
  final String id;
  String title;
  String body;
  DateTime updatedAt;

  Note({
    required this.id,
    this.title = '',
    this.body = '',
    DateTime? updatedAt,
  }) : updatedAt = updatedAt ?? DateTime.now();

  void touch() => updatedAt = DateTime.now();
}
