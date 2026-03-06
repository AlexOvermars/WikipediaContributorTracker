/// Holds the data for each wikipedia page revision
class Revision {
  late String username;
  late DateTime timestamp;

  Revision(dynamic revisionData) {
    username = revisionData["user"];
    timestamp = DateTime.parse(revisionData["timestamp"]);
  }
}