class Note {
  final String title;
  final String noteContent;
  final String createdAt;

  const Note({
    required this.title,
    required this.noteContent,
    required this.createdAt,
  });

  String get content => noteContent;
  String get date => createdAt;

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'noteContent': noteContent,
      'createdAt': createdAt,
    };
  }

  factory Note.fromJson(Map<String, dynamic> json) {
    return Note(
      title: json['title'] ?? '',
      noteContent: json['noteContent'] ?? '',
      createdAt: json['createdAt'] ?? '',
    );
  }
}


