import 'package:flutter/material.dart';
import 'export_service.dart';

class ScanResultViewer extends StatelessWidget {
  const ScanResultViewer({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy scan result data
    final studentName = 'Juan Dela Cruz';
    final score = 42;
    final totalItems = 50;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Scan Result Viewer'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Student: $studentName', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text('Score: $score / $totalItems', style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () async {
                final file = await ExportService.generatePdf(
                  studentName: studentName,
                  score: score,
                  totalItems: totalItems,
                  qrData: 'https://verify.tsekpoint.com/result?id=123456',
                );

                await ExportService.sharePdf(file);
              },
              icon: const Icon(Icons.picture_as_pdf),
              label: const Text('Export as PDF'),
            ),
          ],
        ),
      ),
    );
  }
}
