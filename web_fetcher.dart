import 'package:http/http.dart' as http;

class WebFetcher {
  /// Grabs JSON from given links
  Future<http.Response> fetchJsonFromURL(String url) async {
    Future<http.Response> jsonFromURL = http.get(Uri.parse(url));
    return await jsonFromURL;
  }
}