import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../models/eskul.dart';
import '../services/eskul_service.dart';

class EskulPdfView extends StatelessWidget {
  const EskulPdfView({super.key});

  Future<Uint8List> generatePdf() async {
    final pdf = pw.Document();

    final List<Eskul> data = await EskulService.getEskul();

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                'LAPORAN DATA ESKUL',
                style: pw.TextStyle(
                  fontSize: 18,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 16),
              pw.Table.fromTextArray(
                headers: ['No', 'NIS', 'Nama Eskul', 'Nilai', 'Keterangan'],
                data: List.generate(
                  data.length,
                  (index) => [
                    '${index + 1}',
                    data[index].nis,
                    data[index].namaEskul,
                    data[index].nilai,
                    data[index].keterangan,
                  ],
                ),
                headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                cellAlignment: pw.Alignment.centerLeft,
                headerDecoration: const pw.BoxDecoration(
                  color: PdfColors.grey300,
                ),
              ),
            ],
          );
        },
      ),
    );

    return pdf.save();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Export PDF Eskul')),
      body: PdfPreview(build: (format) => generatePdf()),
    );
  }
}
