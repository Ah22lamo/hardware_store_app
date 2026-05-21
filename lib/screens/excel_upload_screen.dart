import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;
import 'package:intl/intl.dart';
import 'dart:typed_data';

// تم إبقاء syncfusion للعمليات الحسابية وإضافة حزمة excel للصور
import 'package:syncfusion_flutter_xlsio/xlsio.dart' as xlsio;
import 'package:excel/excel.dart' as apk_excel; // حزمة استخراج الصور والصفوف الكاملة
import 'package:file_picker/file_picker.dart' show FilePicker, FileType;
import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../services/local_db_service.dart';

class ExcelUploadScreen extends StatefulWidget {
  const ExcelUploadScreen({super.key});

  @override
  State<ExcelUploadScreen> createState() => _ExcelUploadScreenState();
}

class _ExcelUploadScreenState extends State<ExcelUploadScreen> {
  List<String> headers = [];
  List<List<String>> rows = []; 
  bool loading = false;
  String? filename;
  List<ExcelUploadEntry> savedUploads = [];

  String? selectedCurrency;
  String? selectedAccount;

  final List<String> currencies = ['ريال يمني', 'ريال سعودي', 'دولار أمريكي', 'درهم إماراتي'];
  final List<String> accounts = ['حساب المبيعات الرئيسي', 'المخزن العام', 'حساب المشتريات', 'الصندوق التجاري'];

  @override
  void initState() {
    super.initState();
    _loadSavedUploads();
  }

  Future<void> _loadSavedUploads() async {
    final uploads = await LocalDatabase.getUploads();
    setState(() {
      savedUploads = uploads;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "استيراد بيانات Excel والروابط الذكية",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Directionality(
        textDirection: ui.TextDirection.rtl,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              _buildPickerCard(),
              const SizedBox(height: 16),
              _buildUserInputsCard(),
              const SizedBox(height: 12),
              if (filename != null) 
                Text('الملف النشط: $filename', style: const TextStyle(color: AppColors.textGrey, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Expanded(
                child: ListView(
                  children: [
                    _buildPreview(),
                    if (savedUploads.isNotEmpty) ...[
                      const SizedBox(height: 20),
                      _buildSavedUploads(),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))
                      ),
                      onPressed: rows.isEmpty || loading || selectedCurrency == null || selectedAccount == null 
                          ? null 
                          : _saveToLocalDatabase,
                      child: loading 
                          ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.black)) 
                          : const Text('بدء مزامنة البيانات وحفظ الإعدادات', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPickerCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.fieldFill,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
      ),
      child: Column(
        children: [
          const Icon(Icons.drive_folder_upload, size: 64, color: AppColors.primary),
          const SizedBox(height: 8),
          const Text('اختر ملف Excel المطابق للجدول', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          const Text('سيقوم التطبيق باستخراج الصور من العمود الأول وربط البيانات أوفلاين', style: TextStyle(color: AppColors.textGrey, fontSize: 12), textAlign: TextAlign.center),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: _pickFile,
            icon: const Icon(Icons.file_open),
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.black),
            label: const Text('اختيار ملف الإكسل'),
          )
        ],
      ),
    );
  }

  Widget _buildUserInputsCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.fieldFill,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('إعدادات المعاملة والمدخلات (مطلوب):', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  dropdownColor: AppColors.fieldFill,
                  value: selectedCurrency,
                  hint: const Text('اختر العملة', style: TextStyle(color: AppColors.textGrey, fontSize: 13)),
                  items: currencies.map((currency) {
                    return DropdownMenuItem(value: currency, child: Text(currency, style: const TextStyle(color: Colors.white)));
                  }).toList(),
                  onChanged: (val) => setState(() => selectedCurrency = val),
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: DropdownButtonFormField<String>(
                  dropdownColor: AppColors.fieldFill,
                  value: selectedAccount,
                  hint: const Text('اختر الحساب الدفتري', style: TextStyle(color: AppColors.textGrey, fontSize: 13)),
                  items: accounts.map((acc) {
                    return DropdownMenuItem(value: acc, child: Text(acc, style: const TextStyle(color: Colors.white)));
                  }).toList(),
                  onChanged: (val) => setState(() => selectedAccount = val),
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPreview() {
    if (rows.isEmpty) {
      return const Center(child: Padding(
        padding: EdgeInsets.only(top: 30),
        child: Text('لم يتم استخراج جداول صالحة للعرض حتى الآن', style: TextStyle(color: AppColors.textGrey)),
      ));
    }

    final displayHeaders = headers.isNotEmpty ? headers : List.generate(rows.first.length, (i) => 'عمود ${i + 1}');

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DataTable(
            headingRowColor: WidgetStateProperty.all(Colors.white.withValues(alpha: 0.05)),
            columns: displayHeaders.map((h) {
              return DataColumn(label: Text(h, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary)));
            }).toList(),
            rows: rows.map((r) {
              return DataRow(cells: r.map((c) {
                if (c.startsWith('IMAGE_BASE64:')) {
                  // إذا كانت الخلية تحتوي على صورة مستخرجة، نقوم برسمها مباشرة في الجدول كمعاينة للمستخدم
                  try {
                    final base64String = c.split('IMAGE_BASE64:').last;
                    final bytes = base64Decode(base64String);
                    return DataCell(
                      Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Image.memory(bytes, width: 40, height: 40, fit: BoxFit.cover),
                      )
                    );
                  } catch (e) {
                    return const DataCell(Text('🖼️ [صورة تالفة]'));
                  }
                }
                return DataCell(Text(c, style: const TextStyle(color: Colors.white70)));
              }).toList());
            }).toList(),
          ),
          const SizedBox(height: 8),
          Text('إجمالي الصفوف المستخرجة بنجاح: ${rows.length}', style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildSavedUploads() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.fieldFill,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.1)),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('سجل الملفات المحفوظة محلياً', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.white)),
          const SizedBox(height: 12),
          ...savedUploads.map((upload) {
            return Card(
              color: AppColors.background,
              child: ListTile(
                title: Text(upload.fileName, style: const TextStyle(color: Colors.white, fontSize: 13)),
                subtitle: Text('${upload.rows.length} صفوف مزامنة', style: const TextStyle(color: AppColors.textGrey, fontSize: 11)),
                trailing: IconButton(
                  icon: const Icon(Icons.remove_red_eye, color: AppColors.primary, size: 20),
                  onPressed: () {
                    setState(() {
                      filename = upload.fileName;
                      headers = upload.headers;
                      rows = upload.rows;
                    });
                  },
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Future<void> _pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      allowMultiple: false, 
      type: FileType.custom, 
      allowedExtensions: ['xlsx', 'csv']
    );
    if (result == null) return;

    setState(() {
      filename = result.files.first.name;
      rows = [];
      headers = [];
      loading = true;
    });

    final fileBytes = result.files.first.bytes;
    final filePath = result.files.first.path;

    if (fileBytes != null) {
      final ext = result.files.first.extension?.toLowerCase();
      if (ext == 'xlsx') {
        _parseXlsxWithImages(fileBytes);
      } else if (ext == 'csv') {
        final content = utf8.decode(fileBytes);
        _parseCsv(content);
      }
    } else if (filePath != null) {
      final file = File(filePath);
      final ext = filePath.split('.').last.toLowerCase();
      if (ext == 'xlsx') {
        final bytes = await file.readAsBytes();
        _parseXlsxWithImages(bytes);
      } else if (ext == 'csv') {
        final content = await file.readAsString();
        _parseCsv(content);
      }
    }
    setState(() => loading = false);
  }

  void _parseCsv(String content) {
    final lines = const LineSplitter().convert(content);
    if (lines.isEmpty) return;

    final List<List<String>> parsedRows = [];
    List<String> tempHeaders = [];

    for (int i = 0; i < lines.length; i++) {
      final cells = _splitCsvLine(lines[i]);
      if (cells.every((cell) => cell.isEmpty)) continue; 

      if (tempHeaders.isEmpty) {
        tempHeaders = cells; 
      } else {
        parsedRows.add(cells);
      }
    }

    setState(() {
      headers = tempHeaders;
      rows = parsedRows;
    });
  }

  List<String> _splitCsvLine(String line) {
    final List<String> result = [];
    final StringBuffer cur = StringBuffer();
    bool inQuotes = false;
    for (int i = 0; i < line.length; i++) {
      final ch = line[i];
      if (ch == '"') {
        if (inQuotes && i + 1 < line.length && line[i + 1] == '"') {
          cur.write('"');
          i++;
        } else {
          inQuotes = !inQuotes;
        }
      } else if (ch == ',' && !inQuotes) {
        result.add(cur.toString());
        cur.clear();
      } else {
        cur.write(ch);
      }
    }
    result.add(cur.toString());
    return result.map((s) => s.trim()).toList();
  }

  // الدالة المتطورة لحل مشاكل استخراج الصور والصفوف كاملة بالتوافق المتبادل
  void _parseXlsxWithImages(List<int> bytes) {
    try {
      final apk_excel.Excel excel = apk_excel.Excel.decodeBytes(bytes);
      if (excel.tables.keys.isEmpty) {
        setState(() => rows = []);
        return;
      }

      // قراءة الصفحة الأولى الافتراضية
      final String sheetName = excel.tables.keys.first;
      final apk_excel.Sheet sheet = excel.tables[sheetName]!;

      List<String> tempHeaders = [];
      final List<List<String>> parsedDataRows = [];

      int targetHeaderRowIndex = -1;

      // 1. الفحص الذكي لاستخراج أول جدول حقيقي وتجاهل العناوين الجانبية المتناثرة
      for (int r = 0; r < sheet.maxRows; r++) {
        final List<apk_excel.Data?> rowCells = sheet.rows[r];
        List<String> currentLineValues = [];

        for (var cell in rowCells) {
          currentLineValues.add(cell?.value?.toString().trim() ?? '');
        }

        int filledCells = currentLineValues.where((val) => val.isNotEmpty).length;
        // إذا احتوى الصف على نصوص متعددة وليس عشوائياً، فهو رأس الجدول (Header)
        if (filledCells > 1 && currentLineValues.any((h) => double.tryParse(h) == null)) {
          tempHeaders = currentLineValues;
          targetHeaderRowIndex = r;
          break;
        }
      }

      if (tempHeaders.isEmpty) {
        tempHeaders = List.generate(sheet.maxCols, (i) => 'عمود ${i + 1}');
        targetHeaderRowIndex = -1;
      }

      // 2. قراءة الصفوف وربط بايتات الصور بالعمود الأول تلقائياً أوفلاين
      for (int r = targetHeaderRowIndex + 1; r < sheet.maxRows; r++) {
        final List<apk_excel.Data?> rowCells = sheet.rows[r];
        final List<String> rowData = List<String>.filled(sheet.maxCols, '', growable: false);
        bool hasData = false;

        for (int c = 0; c < sheet.maxCols; c++) {
          if (c < rowCells.length) {
            final cell = rowCells[c];
            String valueStr = '';
            if (cell?.value != null) {
              if (cell!.value is DateTime) {
                valueStr = DateFormat('yyyy/MM/dd').format(cell.value as DateTime);
              } else {
                valueStr = cell.value.toString();
              }
            }
            rowData[c] = valueStr.trim();
            if (valueStr.trim().isNotEmpty) hasData = true;
          }
        }

        // استخراج بايتات الصور المدمجة في هذا الصف (إذا كانت موجودة في العمود الأول كصورة منتج)
        // حزمة excel تحفظ الصور في كائن منفصل مرتب بالإحداثيات الموضعية للمستند
        if (excel.images.isNotEmpty) {
          for (var imageKey in excel.images.keys) {
            // التحقق مما إذا كانت إحداثيات الصورة تقع في الصف الحالي [r] والعمود الأول [0]
            if (imageKey.contains('R$r') || imageKey.toLowerCase().contains('_${r}_0')) {
              List<int>? imgBytes = excel.images[imageKey];
              if (imgBytes != null && imgBytes.isNotEmpty) {
                String base64Image = base64Encode(imgBytes);
                rowData[0] = 'IMAGE_BASE64:$base64Image'; // نضع ترميز الصورة في العمود الأول المخصص لها
                hasData = true;
              }
            }
          }
        }

        if (hasData) {
          parsedDataRows.add(rowData);
        }
      }

      setState(() {
        headers = tempHeaders;
        rows = parsedDataRows; // الآن جلبنا كافة الصفوف دون أي اقتطاع عشوائي
      });

    } catch (e) {
      debugPrint('حدث خطأ مجمع أثناء القراءة المتقدمة: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('تعذر فحص هيكل الجداول الداخلي: $e'))
      );
    }
  }

  Future<void> _saveToLocalDatabase() async {
    if (selectedCurrency == null || selectedAccount == null) return;
    
    setState(() => loading = true);
    final messenger = ScaffoldMessenger.of(context);

    // دمج الإدخالات المخصصة للعملة والحساب مع تجميعة الحفظ لضمان بقائها تابعة للمستخدم
    final finalFileName = "${filename ?? 'تنزيل'} ($selectedAccount - $selectedCurrency)";

    final savedId = await LocalDatabase.insertUpload(
      fileName: finalFileName,
      headers: headers,
      rows: rows, 
    );
    
    setState(() => loading = false);
    if (savedId > 0) {
      messenger.showSnackBar(SnackBar(content: Text('تمت مزامنة الجدول بنجاح للحساب: $selectedAccount')));
      await _loadSavedUploads();
    } else {
      messenger.showSnackBar(const SnackBar(content: Text('فشل في مزامنة وحفظ البيانات')));
    }
  }
}