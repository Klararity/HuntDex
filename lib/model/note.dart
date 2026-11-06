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
}

final List<Note> initialNotes = [
  const Note(
    title: 'Weakness Anjanath Bagi Bowgun (Pierce).',
    noteContent:
        'Serang Hindlegs dari depan atau belakang harusnya bisa memaksimalkan damage dari piercenya.',
    createdAt: '20 Okt 2026',
  ),
];
