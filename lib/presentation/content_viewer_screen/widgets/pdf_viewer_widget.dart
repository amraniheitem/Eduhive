import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

/// PDF viewer widget with zoom, scroll, and annotation features
class PdfViewerWidget extends StatefulWidget {
  final String pdfUrl;

  const PdfViewerWidget({super.key, required this.pdfUrl});

  @override
  State<PdfViewerWidget> createState() => _PdfViewerWidgetState();
}

class _PdfViewerWidgetState extends State<PdfViewerWidget> {
  final PdfViewerController _pdfViewerController = PdfViewerController();
  int _currentPage = 1;
  int _totalPages = 0;
  bool _showToolbar = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: double.infinity,
      height: 70.h,
      child: Stack(
        children: [
          // PDF Viewer
          SfPdfViewer.network(
            widget.pdfUrl,
            controller: _pdfViewerController,
            onDocumentLoaded: (PdfDocumentLoadedDetails details) {
              setState(() {
                _totalPages = details.document.pages.count;
              });
            },
            onPageChanged: (PdfPageChangedDetails details) {
              setState(() {
                _currentPage = details.newPageNumber;
              });
            },
          ),

          // Top toolbar
          if (_showToolbar)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  boxShadow: [
                    BoxShadow(
                      color: theme.colorScheme.shadow,
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Page $_currentPage of $_totalPages',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            _pdfViewerController.previousPage();
                          },
                          icon: CustomIconWidget(
                            iconName: 'arrow_back',
                            color: theme.colorScheme.onSurface,
                            size: 5.w,
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            _pdfViewerController.nextPage();
                          },
                          icon: CustomIconWidget(
                            iconName: 'arrow_forward',
                            color: theme.colorScheme.onSurface,
                            size: 5.w,
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            _pdfViewerController.zoomLevel =
                                _pdfViewerController.zoomLevel + 0.25;
                          },
                          icon: CustomIconWidget(
                            iconName: 'zoom_in',
                            color: theme.colorScheme.onSurface,
                            size: 5.w,
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            _pdfViewerController.zoomLevel =
                                _pdfViewerController.zoomLevel - 0.25;
                          },
                          icon: CustomIconWidget(
                            iconName: 'zoom_out',
                            color: theme.colorScheme.onSurface,
                            size: 5.w,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

          // Toggle toolbar button
          Positioned(
            top: 8.h,
            right: 3.w,
            child: FloatingActionButton(
              mini: true,
              onPressed: () {
                setState(() {
                  _showToolbar = !_showToolbar;
                });
              },
              backgroundColor: theme.colorScheme.primary,
              child: CustomIconWidget(
                iconName: _showToolbar ? 'visibility_off' : 'visibility',
                color: theme.colorScheme.onPrimary,
                size: 5.w,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _pdfViewerController.dispose();
    super.dispose();
  }
}
