class Book {
  final int index;
  final String title;
  final String originalTitle;
  final String releaseDate;
  final String description;
  final int pages;
  final String cover;

  Book({
    required this.index,
    required this.title,
    required this.originalTitle,
    required this.releaseDate,
    required this.description,
    required this.pages,
    required this.cover,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      index: json['index'] ?? 0,
      title: json['title'] ?? '',
      originalTitle: json['originalTitle'] ?? '',
      releaseDate: json['releaseDate'] ?? '',
      description: json['description'] ?? '',
      pages: json['pages'] ?? 0,
      cover: json['cover'] ?? '',
    );
  }
}