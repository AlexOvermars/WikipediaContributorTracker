class PageNameFetcher {
  /// Returns the page name from parsed Wikipedia JSON
  String getPageNameFromJSON (Map<String, dynamic> parsedJson) {
    Map<String, dynamic> pagesList = parsedJson["query"]["pages"].values.first;
    String pageTitle = pagesList["title"];
    return pageTitle;
  }
}