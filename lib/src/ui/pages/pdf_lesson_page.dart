import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:url_launcher/url_launcher.dart';

class PdfLessonPage extends StatefulWidget {
  const PdfLessonPage({super.key, required this.title, required this.url});

  final String title;
  final String url;

  @override
  State<PdfLessonPage> createState() => _PdfLessonPageState();
}

class _PdfLessonPageState extends State<PdfLessonPage> {
  String? _error;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: <Widget>[
          IconButton(
            onPressed: _openInBrowser,
            icon: const Icon(Icons.open_in_new),
            tooltip: 'Open in browser',
          ),
        ],
      ),
      body: _error != null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Unable to load PDF right now.\n$_error',
                  textAlign: TextAlign.center,
                ),
              ),
            )
          : SfPdfViewer.network(
              widget.url,
              canShowPaginationDialog: true,
              canShowScrollStatus: true,
              onDocumentLoadFailed: (details) {
                if (!mounted) {
                  return;
                }
                setState(() => _error = details.description);
              },
            ),
    );
  }

  Future<void> _openInBrowser() async {
    final uri = Uri.tryParse(widget.url);
    if (uri == null) {
      return;
    }
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}
