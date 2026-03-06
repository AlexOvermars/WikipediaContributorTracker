import 'package:wiki_tracker/revision.dart';

class RevisionFetcher {
  /// Given the parsed JSON of the wikipedia page, returns a list of revisions
  List<Revision> getRevisionsFromJson (Map<String, dynamic> parsedJson) {
    Map<String, dynamic> pagesList = parsedJson["query"]["pages"].values.first;
    if (pagesList.values.first == 0) {
      return [];
    }
    List<dynamic> parsedRevisionsList = pagesList["revisions"];
    return _createRevisionList(parsedRevisionsList);
  }

  List<Revision> _createRevisionList (List<dynamic> dynamicList) {
    List<Revision> revisionsList = [];
    for (dynamic revisionDynamic in dynamicList) {
      Revision revisionElement = Revision(revisionDynamic);
      revisionsList.add(revisionElement);
    }
    return revisionsList;
  }
}