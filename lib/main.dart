import 'package:flutter/material.dart';
import 'scan_result_viewer.dart';

void main() {
  runApp(const TsekPointMobileApp());
}

class TsekPointMobileApp extends StatelessWidget {
  const TsekPointMobileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TsekPointMobile',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const ScanResultViewer(),
      },
    );
  }
}
