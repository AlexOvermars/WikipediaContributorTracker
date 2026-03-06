class WikipediaUrlBuilder {
  /// Creates a url for a specified wikipedia page
  String buildWikipediaURL (String pageName, int numberOfRevisions) {
    return "https://en.wikipedia.org/w/api.php?action=query&format=json&prop=revisions&titles=$pageName&rvprop=timestamp|user&rvlimit=$numberOfRevisions&redirects";
  }
}