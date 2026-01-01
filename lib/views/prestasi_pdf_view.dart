import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../models/prestasi.dart';
import '../services/prestasi_service.dart';

class PrestasiPdfView extends StatelessWidget {
  const PrestasiPdfView({super.key});

  Future<Uint8List> generatePdf() async {
    final pdf = pw.Document();
    final List<Prestasi> data = await PrestasiService.getPrestasi();

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                'LAPORAN DATA PRESTASI',
                style: pw.TextStyle(
                  fontSize: 18,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 16),
              pw.Table.fromTextArray(
                headers: ['No', 'NIS', 'Nama Prestasi', 'Keterangan'],
                data: List.generate(
                  data.length,
                  (index) => [
                    '${index + 1}',
                    data[index].nis,
                    data[index].namaPrestasi,
                    data[index].keterangan,
                  ],
                ),
                headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                headerDecoration: const pw.BoxDecoration(
                  color: PdfColors.grey300,
                ),
                cellAlignment: pw.Alignment.centerLeft,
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
      appBar: AppBar(title: const Text('Export PDF Prestasi')),
      body: PdfPreview(build: (format) => generatePdf()),
    );
  }
}
