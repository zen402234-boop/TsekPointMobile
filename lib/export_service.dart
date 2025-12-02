// ignore_for_file: deprecated_member_use

import 'dart:io' show File;
import 'dart:ui' as ui;
import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';

class ExportService {
  /// Generates a PDF with student info, score, and QR code
  static Future<File> generatePdf({
    required String studentName,
    required int score,
    required int totalItems,
    required String qrData,
  }) async {
    final pdf = pw.Document();

    final qrImage = await _generateQrImage(qrData);

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text('Scan Result', style: const pw.TextStyle(fontSize: 24)),
              pw.SizedBox(height: 16),
              pw.Text('Student: $studentName',
                  style: const pw.TextStyle(fontSize: 18)),
              pw.Text('Score: $score / $totalItems',
                  style: const pw.TextStyle(fontSize: 18)),
              pw.SizedBox(height: 24),
              pw.Text('Verification QR:',
                  style: const pw.TextStyle(fontSize: 16)),
              pw.SizedBox(height: 8),
              pw.Image(qrImage, width: 120, height: 120),
            ],
          );
        },
      ),
    );

    final outputDir = await getApplicationDocumentsDirectory();
    final file = File(
        "${outputDir.path}/ScanResult_${studentName.replaceAll(' ', '_')}.pdf");
    await file.writeAsBytes(await pdf.save());
    return file;
  }

  /// Shares the generated PDF file
  static Future<void> sharePdf(File file) async {
    await Share.shareXFiles([XFile(file.path)], text: 'Scan result PDF');
  }

  /// Converts QR data into a pw.Image for embedding in PDF
  static Future<pw.ImageProvider> _generateQrImage(String data) async {
    final painter = QrPainter(
      data: data,
      version: QrVersions.auto,
      gapless: true,
    );

    final uiImage = await painter.toImage(240);
    final byteData = await uiImage.toByteData(format: ui.ImageByteFormat.png);
    final bytes = byteData!.buffer.asUint8List();
    return pw.MemoryImage(bytes);
  }
}
