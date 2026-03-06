import 'package:flutter/material.dart';
import 'package:wiki_tracker/wiki_tracker.dart';
import 'package:wiki_tracker/revision.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wikipedia Revision Tracker',
      home: const WikipediaApp(),
    );
  }
}

class WikipediaApp extends StatelessWidget {
  const WikipediaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Wiki Revision Tracker'),
        centerTitle: true,
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: _MainView(),
      ),
    );
  }
}

class _MainView extends StatefulWidget {
  const _MainView();
  @override
  State<_MainView> createState() => _MainViewState();
}

class _MainViewState extends State<_MainView> {
  final _wikiEditTracker = WikipediaRevisionTracker();
  final _textInput = TextEditingController();
  List<Revision> _displayedRevisionsList = [];
  String _pageTitle = '';
  String _errorString = '';

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        TextField(
          controller: _textInput,
          textAlign: TextAlign.center,
          decoration: const InputDecoration(
            labelText: 'Enter Wikipedia Page Name',
            border: OutlineInputBorder(),
          ),
        ),

        ElevatedButton(
          onPressed: _retrieveWikipediaRevisions,
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            textStyle: const TextStyle(fontSize: 16),
          ),
          child: const Text('Get Revisions'),
        ),

        const SizedBox(height: 20),
        const Text(
          'Revisions: ',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),

        SizedBox(
          height: 30,
          child: _displayedRevisionsList.isEmpty
              ? const SizedBox.shrink()
              : Center(child: Text('Page name: $_pageTitle', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold))),
        ),

        SizedBox(
          height: 30,
          child: _errorString==''
              ? const SizedBox.shrink()
              : Center(child: Text(_errorString, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold))),
        ),

        Expanded(
          child: _displayedRevisionsList.isEmpty
              ? const Center(child: Text('No revisions found.'))
              : SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: DataTable(
                  columnSpacing: 30,
                  headingRowHeight: 40,
                  columns: const [
                    DataColumn(label: Text('Revision #', style: TextStyle(fontWeight: FontWeight.bold))),
                    DataColumn(label: Text('Username', style: TextStyle(fontWeight: FontWeight.bold))),
                    DataColumn(label: Text('Timestamp', style: TextStyle(fontWeight: FontWeight.bold))),
                  ],
                  rows: _displayedRevisionsList.map((rev) {
                    int index = _displayedRevisionsList.indexOf(rev) + 1;
                    return DataRow(cells: [
                      DataCell(Text(index.toString())),
                      DataCell(Text(rev.username)),
                      DataCell(Text(rev.timestamp.toString())),
                    ]);
                  }).toList(),
                ),
              ),
          ),
      ],
    );
  }

  void _retrieveWikipediaRevisions() async {
    try {
      final pageNameInput = _textInput.text;
      final (pageTitle, revisionsList) = await _wikiEditTracker.getWikipediaRevisions(pageNameInput);

      if (revisionsList.isEmpty) {
        throw 'No revisions found, the page may not exist.';
      }

      setState(() {
        _displayedRevisionsList = revisionsList;
        _pageTitle = pageTitle;
        _errorString = '';
      });
    }
    catch (e) {
      String errorMessage = "A Network Error Has Occurred";
      if (e == 'No revisions found, the page may not exist.') {
        errorMessage = "Page not found. Please check the page name.";
      }

      setState(() {
        _errorString = errorMessage;
        _displayedRevisionsList = [];
      });
    }
  }
}
