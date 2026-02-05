class TitleSet {
  TitleSet({
    required this.canonical,
    required this.normalized,
    required this.display,
  });

  /// The canonical title of the page.
  /// the DB key (non-prefixed), e.g. may have _ instead of spaces,
  /// best for making request URIs, still requires Percent-encoding
  String canonical;

  /// The normalized title of the page.
  /// the normalized title (https://www.mediawiki.org/wiki/API:Query#Example_2:_Title_normalization),
  /// e.g. may have spaces instead of _
  String normalized;

  /// the title as it should be displayed to the user
  String display;

  /// Returns a new [TitleSet] instance
  static TitleSet fromJson(Map<String, Object?> json) {
    return switch (json) {
      {
        'canonical': final String canonical,
        'normalized': final String normalized,
        'display': final String display,
      } =>
        TitleSet(
          canonical: canonical,
          normalized: normalized,
          display: display,
        ),
      _ => throw FormatException('Invalid TitleSet JSON format', json),
    };
  }

  @override
  String toString() {
    return 'TitleSet['
        'canonical=$canonical, '
        'normalized=$normalized, '
        'display=$display'
        ']';
  }
}
