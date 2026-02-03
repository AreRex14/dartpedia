import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../model/summary.dart';

Future<Summary> getRandomArticleSummary() async {
  final http.Client client = http.Client();
  try {
    final Uri uri = Uri.https(
      'en.wikipedia.org',
      '/api/rest_v1/page/random/summary',
    );

    final http.Response response = await client.get(uri);

    if (response.statusCode == 200) {
      final Map<String, Object?> jsonResponse =
          jsonDecode(response.body) as Map<String, Object?>;
      return Summary.fromJson(jsonResponse);
    } else {
      throw HttpException(
        '[WikipediaDart.getRandomArticle] '
        'statusCode=${response.statusCode}, body=${response.body}',
      );
    }
  } on FormatException {
    // todo: log exception
    rethrow;
  } finally {
    client.close();
  }
}

Future<Summary> getArticleSummaryByTitle(String articleTitle) async {
  final http.Client client = http.Client();
  try {
    final Uri uri = Uri.https(
      'en.wikipedia.org',
      '/api/rest_v1/page/summary/$articleTitle',
    );

    final http.Response response = await client.get(uri);

    if (response.statusCode == 200) {
      final Map<String, Object?> jsonResponse =
          jsonDecode(response.body) as Map<String, Object?>;
      return Summary.fromJson(jsonResponse);
    } else {
      throw HttpException(
        '[WikipediaDart.getArticleSummaryByTitle] '
        'statusCode=${response.statusCode}, body=${response.body}',
      );
    }
  } on FormatException {
    // todo: log exception
    rethrow;
  } finally {
    client.close();
  }
}
