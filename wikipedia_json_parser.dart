import 'dart:convert';
import 'package:http/http.dart' as http;

class WikipediaJsonParser {
  /// Parses the JSON from a specified wikipedia page
  dynamic parseJSON (http.Response jsonFromUrl) {
    return json.decode(jsonFromUrl.body);
  }
}