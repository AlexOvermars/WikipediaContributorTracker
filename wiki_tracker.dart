import 'package:http/http.dart' as http;
import 'package:wiki_tracker/page_name_fetcher.dart';
import 'package:wiki_tracker/web_fetcher.dart';
import 'package:wiki_tracker/wikipedia_json_parser.dart';
import 'package:wiki_tracker/url_builder.dart';
import 'package:wiki_tracker/revision_fetcher.dart';
import 'package:wiki_tracker/revision.dart';

class WikipediaRevisionTracker {
  Future<(String, List<Revision>)> getWikipediaRevisions (String wikiPageName) async {
    WikipediaUrlBuilder urlBuilder = WikipediaUrlBuilder();
    String wikipediaPageURL = urlBuilder.buildWikipediaURL(wikiPageName, 30);

    WebFetcher fetcher = WebFetcher();
    http.Response fetchedResponse = await fetcher.fetchJsonFromURL(
        wikipediaPageURL);

    WikipediaJsonParser parser = WikipediaJsonParser();
    Map<String, dynamic> parsedJson = parser.parseJSON(fetchedResponse);

    RevisionFetcher revisionFetcher = RevisionFetcher();
    List<Revision> revisions = revisionFetcher.getRevisionsFromJson(
        parsedJson);

    PageNameFetcher titleFetcher = PageNameFetcher();
    String pageTitle = titleFetcher.getPageNameFromJSON(parsedJson);

    return (pageTitle, revisions);
  }
}