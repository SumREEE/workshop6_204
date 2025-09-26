class Note {
  int? id; // primary key, auto-increment
  String title;
  String description;
  DateTime createdAt;

  // Constructor
  Note({
    this.id,
    required this.title,
    required this.description,
    required this.createdAt,
  });

  // แปลง Note เป็น Map สำหรับ insert ลง SQLite
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'createdAt': createdAt.toIso8601String(), // เก็บเป็น String
    };
  }

  // แปลง Map จาก SQLite เป็น Note
  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      createdAt: DateTime.parse(map['createdAt']),
    );
  }
}
