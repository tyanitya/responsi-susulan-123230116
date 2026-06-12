class Book {
  final int number;
  final String title;
  final String releaseDate;
  final String description;
  final int pages;
  final String cover;

  Book({
    required this.number,
    required this.title,
    required this.releaseDate,
    required this.description,
    required this.pages,
    required this.cover,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      number: json['number'] ?? 0,
      title: json['title'] ?? 'No Title',
      releaseDate: json['releaseDate'] ?? '-',
      description: json['description'] ?? '-',
      pages: json['pages'] ?? 0,
      cover: json['cover'] ?? '',
    );
  }
}