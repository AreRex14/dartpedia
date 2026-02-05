class Article {
  Article({required this.title, required this.extract});

  final String title;
  final String extract;

  static List<Article> listFromJson(Map<String, Object?> json) {
    return switch (json) {
      {'query': {'pages': final Map<String, Object?> pages}} =>
        pages.values.map((pageJson) {
          return switch (pageJson) {
            {'title': final String title, 'extract': final String extract} =>
              Article(title: title, extract: extract),
            _ => throw FormatException('Invalid Article JSON format', pageJson),
          };
        }).toList(),
      _ => throw FormatException('Invalid Articles JSON format', json),
    };
  }

  Map<String, Object?> toJson() => <String, Object?>{
    'title': title,
    'extract': extract,
  };

  @override
  String toString() {
    return 'Article[title=$title, extract=$extract]';
  }
}
