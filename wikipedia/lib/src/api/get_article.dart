import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../model/article.dart';

Future<List<Article>> getArticleByTitle(String title) async {
  final http.Client client = http.Client();
  try {
    final Uri uri = Uri.https(
      'en.wikipedia.org',
      '/w/api.php',
      <String, Object?>{
        // order matters - explaintext must come after prop
        'action': 'query',
        'format': 'json',
        'titles': title.trim(),
        'prop': 'extracts',
        'explaintext': '',
      },
    );

    final http.Response response = await client.get(uri);
    if (response.statusCode == 200) {
      final Map<String, Object?> jsonResponse =
          jsonDecode(response.body) as Map<String, Object?>;
      return Article.listFromJson(jsonResponse);
    } else {
      throw HttpException(
        '[ApiClient.getArticleByTitle] '
        'statusCode=${response.statusCode}, '
        'body=${response.body}',
      );
    }
  } on FormatException {
    // todo: log exception
    rethrow;
  } finally {
    client.close();
  }
}
