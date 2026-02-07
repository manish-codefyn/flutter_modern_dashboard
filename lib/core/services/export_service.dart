import 'dart:convert';
import 'dart:typed_data';
import 'package:csv/csv.dart';
import 'package:excel/excel.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'dart:html' as html; // Web-specific download logic

class ExportService {
  static Future<void> exportToExcel(List<List<dynamic>> data, String fileName) async {
    final excel = Excel.createExcel();
    final sheet = excel['Sheet1'];

    for (var row in data) {
      sheet.appendRow(row.map((e) => TextCellValue(e.toString())).toList());
    }

    final bytes = excel.encode();
    if (bytes != null) {
      _downloadFile(bytes, '$fileName.xlsx', 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
    }
  }

  static Future<void> exportToCSV(List<List<dynamic>> data, String fileName) async {
    final csvData = const ListToCsvConverter().convert(data);
    final bytes = utf8.encode(csvData);
    _downloadFile(bytes, '$fileName.csv', 'text/csv');
  }

  static Future<void> exportToPDF(List<List<dynamic>> data, String fileName) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.TableHelper.fromTextArray(
            data: data,
            headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
            cellAlignment: pw.Alignment.centerLeft,
          );
        },
      ),
    );

    await Printing.sharePdf(bytes: await pdf.save(), filename: '$fileName.pdf');
  }

  static void _downloadFile(List<int> bytes, String fileName, String mimeType) {
    final blob = html.Blob([bytes], mimeType);
    final url = html.Url.createObjectUrlFromBlob(blob);
    final anchor = html.AnchorElement(href: url)
      ..setAttribute('download', fileName)
      ..click();
    html.Url.revokeObjectUrl(url);
  }
}
