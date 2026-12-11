import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

class PickedBillPdf {
  final String fileName;
  final int sizeBytes;
  final String? filePath;
  final Uint8List? bytes;

  const PickedBillPdf({
    required this.fileName,
    required this.sizeBytes,
    this.filePath,
    this.bytes,
  });
}

class ElectricityBill {
  String month;
  String period;
  double amount;
  double units;
  String status;
  String paidDate;
  String? pdfFileName;
  int? pdfSizeBytes;
  String? pdfFilePath;
  Uint8List? pdfBytes;

  ElectricityBill({
    required this.month,
    required this.period,
    required this.amount,
    required this.units,
    required this.status,
    required this.paidDate,
    this.pdfFileName,
    this.pdfSizeBytes,
    this.pdfFilePath,
    this.pdfBytes,
  });
}

class BillsScreen extends StatefulWidget {
  final String userId;
  final String electricityProvider;
  final ValueChanged<int>? onNavigate;
  final bool showBottomNav;
  final Future<PickedBillPdf?> Function()? onPickPdf;

  const BillsScreen({
    super.key,
    this.userId = '',
    this.electricityProvider = 'KSEB',
    this.onNavigate,
    this.showBottomNav = true,
    this.onPickPdf,
  });

  @override
  State<BillsScreen> createState() => _BillsScreenState();
}

class _BillsScreenState extends State<BillsScreen> {
  // ZenVolt colour palette
  static const Color cream = Color(0xFFF5F2E8);
  static const Color yellow = Color(0xFFF5C842);
  static const Color charcoal = Color(0xFF292638);
  static const Color lavender = Color(0xFFF0E7F7);
  static const Color muted = Color(0xFF77727F);
  static const Color border = Color(0xFFE8E3D8);
  static const Color red = Color(0xFFE94B55);
  static const Color green = Color(0xFF328568);

  final TextEditingController searchController = TextEditingController();

  String searchQuery = '';

  // Sample electricity bills
  final List<ElectricityBill> bills = [
    ElectricityBill(
      month: 'February 2026',
      period: '01 Feb - 28 Feb',
      amount: 2190,
      units: 284,
      status: 'Paid',
      paidDate: '04 Mar 2026',
    ),
    ElectricityBill(
      month: 'January 2026',
      period: '01 Jan - 31 Jan',
      amount: 2045,
      units: 268,
      status: 'Paid',
      paidDate: '05 Feb 2026',
    ),
    ElectricityBill(
      month: 'December 2025',
      period: '01 Dec - 31 Dec',
      amount: 1890,
      units: 249,
      status: 'Paid',
      paidDate: '06 Jan 2026',
    ),
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  // Format electricity bill amount
  String formatAmount(double amount) {
    final parts = amount.toStringAsFixed(2).split('.');
    final whole = parts[0].replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (match) => ',',
    );

    return parts[1] == '00' ? '₹$whole' : '₹$whole.${parts[1]}';
  }

  // Search functionality
  List<ElectricityBill> get filteredBills {
    final query = searchQuery.toLowerCase().trim();

    return bills.where((bill) {
      final pdfName = bill.pdfFileName?.toLowerCase() ?? '';
      return bill.month.toLowerCase().contains(query) ||
          bill.status.toLowerCase().contains(query) ||
          bill.units.toString().contains(query) ||
          bill.amount.toString().contains(query) ||
          pdfName.contains(query) ||
          (query == 'pdf' && pdfName.isNotEmpty);
    }).toList();
  }

  // Average electricity unit cost
  double get averageUnitRate {
    double totalAmount = 0;
    double totalUnits = 0;

    for (final bill in bills) {
      totalAmount += bill.amount;
      totalUnits += bill.units;
    }

    return totalUnits == 0 ? 0 : totalAmount / totalUnits;
  }

  ElectricityBill? get lastPaidBill {
    for (final bill in bills) {
      if (bill.status == 'Paid') {
        return bill;
      }
    }
    return null;
  }

  bool _isUploadingPdf = false;

  String _formatFileSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    final kb = bytes / 1024;
    if (kb < 1024) return '${kb.toStringAsFixed(1)} KB';
    final mb = kb / 1024;
    return '${mb.toStringAsFixed(2)} MB';
  }

  ({String month, String period}) _inferMonthFromFileName(String fileName) {
    const months = [
      ('january', 'Jan', 31),
      ('february', 'Feb', 28),
      ('march', 'Mar', 31),
      ('april', 'Apr', 30),
      ('may', 'May', 31),
      ('june', 'Jun', 30),
      ('july', 'Jul', 31),
      ('august', 'Aug', 31),
      ('september', 'Sep', 30),
      ('october', 'Oct', 31),
      ('november', 'Nov', 30),
      ('december', 'Dec', 31),
    ];

    final lower = fileName.toLowerCase();
    final yearMatch = RegExp(r'20\d{2}').firstMatch(lower);
    final year = yearMatch?.group(0) ?? DateTime.now().year.toString();

    for (final (full, short, days) in months) {
      if (lower.contains(full) || lower.contains(short.toLowerCase())) {
        final title = '${full[0].toUpperCase()}${full.substring(1)} $year';
        return (month: title, period: '01 $short - $days $short');
      }
    }
    return (month: '', period: '');
  }

  Future<PickedBillPdf?> _pickPdfDocument() async {
    if (widget.onPickPdf != null) {
      return widget.onPickPdf!();
    }

    final file = await FilePicker.pickFile(
      dialogTitle: 'Select Electricity Bill PDF',
      type: FileType.custom,
      allowedExtensions: const ['pdf'],
    );
    if (file == null) return null;

    final bytes = await file.readAsBytes();
    final length = file.lengthSync() ?? bytes.length;
    return PickedBillPdf(
      fileName: file.name,
      sizeBytes: length,
      filePath: file.path,
      bytes: bytes,
    );
  }

  Future<PickedBillPdf?> _selectAndValidatePdf() async {
    try {
      final picked = await _pickPdfDocument();
      if (picked == null) return null;

      if (!picked.fileName.toLowerCase().endsWith('.pdf')) {
        if (mounted) showMessage('Please select a valid .pdf file');
        return null;
      }

      if (picked.sizeBytes <= 0) {
        if (mounted) showMessage('The selected PDF file is empty');
        return null;
      }

      return picked;
    } catch (e) {
      if (mounted) showMessage('Could not pick PDF: $e');
      return null;
    }
  }

  Future<void> _uploadPdfBill() async {
    if (_isUploadingPdf) return;
    setState(() {
      _isUploadingPdf = true;
    });

    PickedBillPdf? picked;
    try {
      picked = await _selectAndValidatePdf();
    } finally {
      if (mounted) {
        setState(() {
          _isUploadingPdf = false;
        });
      }
    }

    if (picked == null || !mounted) return;
    await openBillForm(initialPdf: picked);
  }

  void _showPdfDetailsDialog(ElectricityBill bill) {
    final fileName = bill.pdfFileName ?? 'bill.pdf';
    final sizeText = _formatFileSize(bill.pdfSizeBytes ?? 0);
    final bytes = bill.pdfBytes;
    final hasValidHeader =
        bytes != null &&
        bytes.length >= 4 &&
        String.fromCharCodes(bytes.take(4)) == '%PDF';

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Row(
            children: [
              Icon(Icons.picture_as_pdf_rounded, color: red),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Attached PDF Bill',
                  style: TextStyle(
                    color: charcoal,
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                  ),
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              detailRow('File name', fileName),
              detailRow('File size', sizeText),
              detailRow('Bill month', bill.month),
              detailRow(
                'PDF format',
                hasValidHeader ? 'Verified PDF header' : 'PDF attached',
              ),
              if (bill.pdfFilePath != null && bill.pdfFilePath!.isNotEmpty)
                detailRow('Source path', bill.pdfFilePath!),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Close', style: TextStyle(color: charcoal)),
            ),
          ],
        );
      },
    );
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: charcoal,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // Reusable white card
  Widget whiteCard({
    required Widget child,
    EdgeInsetsGeometry padding = const EdgeInsets.all(14),
  }) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: border),
      ),
      child: child,
    );
  }

  // ZenVolt logo
  Widget zenVoltLogo() {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: charcoal,
        shape: BoxShape.circle,
        border: Border.all(color: yellow, width: 2),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 24,
            height: 27,
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFFB9A0CE)),
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          const Icon(Icons.bolt_rounded, color: yellow, size: 24),
          const Positioned(
            top: 5,
            right: 5,
            child: CircleAvatar(radius: 3.5, backgroundColor: red),
          ),
        ],
      ),
    );
  }

  // Header section
  Widget buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
      child: Row(
        children: [
          zenVoltLogo(),

          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Electricity Bills',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: charcoal,
                  ),
                ),
                Text(
                  widget.userId.isEmpty
                      ? widget.electricityProvider
                      : '${widget.electricityProvider} · '
                            '${widget.userId}',
                  style: const TextStyle(fontSize: 10, color: muted),
                ),
              ],
            ),
          ),

          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: border),
            ),
            child: IconButton(
              onPressed: () {
                showMessage('No new bill notifications');
              },
              icon: const Icon(
                Icons.notifications_none_rounded,
                color: charcoal,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Add Bill and Upload PDF buttons
  Widget buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () {
              openBillForm();
            },
            icon: const Icon(Icons.add, size: 18),
            label: const Text('Add Bill'),
            style: ElevatedButton.styleFrom(
              backgroundColor: yellow,
              foregroundColor: charcoal,
              elevation: 0,
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: ElevatedButton.icon(
            onPressed: _isUploadingPdf ? null : _uploadPdfBill,
            icon: _isUploadingPdf
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: charcoal,
                    ),
                  )
                : const Icon(Icons.upload_file_outlined, size: 18),
            label: Text(_isUploadingPdf ? 'Loading...' : 'Upload PDF'),
            style: ElevatedButton.styleFrom(
              backgroundColor: lavender,
              foregroundColor: charcoal,
              elevation: 0,
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Summary cards
  Widget buildSummaryCards() {
    final lastBill = lastPaidBill;

    return Row(
      children: [
        Expanded(
          child: whiteCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  lastBill == null
                      ? 'Last Paid'
                      : 'Last Paid (${lastBill.month.split(' ').first})',
                  style: const TextStyle(fontSize: 11, color: muted),
                ),

                const SizedBox(height: 6),

                Text(
                  formatAmount(lastBill?.amount ?? 0),
                  style: const TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: charcoal,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  lastBill == null
                      ? 'No paid bills'
                      : 'Paid ${lastBill.paidDate}',
                  style: const TextStyle(fontSize: 10, color: muted),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: whiteCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Avg Unit Rate',
                  style: TextStyle(fontSize: 11, color: muted),
                ),

                const SizedBox(height: 6),

                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: '₹${averageUnitRate.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                          color: charcoal,
                        ),
                      ),
                      const TextSpan(
                        text: '/kWh',
                        style: TextStyle(fontSize: 10, color: muted),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 5),

                const Text(
                  'Based on saved bills',
                  style: TextStyle(fontSize: 10, color: muted),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // Search bar
  Widget buildSearchBar() {
    return TextField(
      controller: searchController,
      onChanged: (value) {
        setState(() {
          searchQuery = value;
        });
      },
      style: const TextStyle(fontSize: 13, color: charcoal),
      decoration: InputDecoration(
        hintText: 'Search month, units, or status...',
        hintStyle: const TextStyle(fontSize: 12, color: muted),
        prefixIcon: const Icon(Icons.search, size: 20, color: muted),
        suffixIcon: searchQuery.isNotEmpty
            ? IconButton(
                onPressed: () {
                  searchController.clear();

                  setState(() {
                    searchQuery = '';
                  });
                },
                icon: const Icon(Icons.close, size: 18),
              )
            : null,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 12,
          horizontal: 12,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: yellow, width: 1.5),
        ),
      ),
    );
  }

  // Paid / Pending badge
  Widget statusBadge(String status) {
    final bool isPaid = status == 'Paid';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: isPaid ? const Color(0xFFE0F3EA) : const Color(0xFFFFEDB5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: isPaid ? green : charcoal,
        ),
      ),
    );
  }

  // Individual monthly bill card
  Widget buildBillCard(ElectricityBill bill) {
    return whiteCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  bill.month,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: charcoal,
                  ),
                ),
              ),

              statusBadge(bill.status),
            ],
          ),

          const SizedBox(height: 4),

          Text(
            bill.status == 'Paid'
                ? '${bill.period} · Paid ${bill.paidDate}'
                : '${bill.period} · Payment pending',
            style: const TextStyle(fontSize: 10, color: muted),
          ),

          const SizedBox(height: 14),

          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Text(
                  formatAmount(bill.amount),
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: charcoal,
                  ),
                ),
              ),

              Text(
                '${bill.units.toStringAsFixed(0)} kWh',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: charcoal,
                ),
              ),
            ],
          ),

          if (bill.pdfFileName != null) ...[
            const SizedBox(height: 10),
            InkWell(
              onTap: () => _showPdfDetailsDialog(bill),
              borderRadius: BorderRadius.circular(10),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: lavender,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: border),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.picture_as_pdf_rounded,
                      size: 16,
                      color: red,
                    ),
                    const SizedBox(width: 7),
                    Expanded(
                      child: Text(
                        bill.pdfFileName!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: charcoal,
                        ),
                      ),
                    ),
                    if (bill.pdfSizeBytes != null) ...[
                      const SizedBox(width: 6),
                      Text(
                        _formatFileSize(bill.pdfSizeBytes!),
                        style: const TextStyle(fontSize: 10, color: muted),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],

          const SizedBox(height: 6),
          const Divider(color: border),

          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () {
                    viewBillDetails(bill);
                  },
                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Row(
                      children: [
                        Icon(
                          Icons.visibility_outlined,
                          size: 16,
                          color: charcoal,
                        ),
                        SizedBox(width: 5),
                        Text(
                          'View details',
                          style: TextStyle(fontSize: 12, color: charcoal),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              IconButton(
                tooltip: 'Edit bill',
                onPressed: () {
                  openBillForm(bill: bill);
                },
                icon: const Icon(Icons.edit_outlined, size: 18, color: muted),
              ),

              IconButton(
                tooltip: 'Delete bill',
                onPressed: () {
                  deleteBill(bill);
                },
                icon: const Icon(Icons.delete_outline, size: 18, color: muted),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // View bill details dialog
  void viewBillDetails(ElectricityBill bill) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text(
            bill.month,
            style: const TextStyle(
              color: charcoal,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              detailRow('Billing period', bill.period),
              detailRow('Provider', widget.electricityProvider),
              detailRow('Bill amount', formatAmount(bill.amount)),
              detailRow('Consumption', '${bill.units.toStringAsFixed(0)} kWh'),
              detailRow(
                'Effective unit cost',
                bill.units == 0
                    ? 'N/A'
                    : '₹${(bill.amount / bill.units).toStringAsFixed(2)}',
              ),
              detailRow('Status', bill.status),
              detailRow(
                'Payment date',
                bill.paidDate.isEmpty ? '-' : bill.paidDate,
              ),
              if (bill.pdfFileName != null)
                detailRow(
                  'PDF attachment',
                  '${bill.pdfFileName!} (${_formatFileSize(bill.pdfSizeBytes ?? 0)})',
                ),
            ],
          ),
          actions: [
            if (bill.pdfFileName != null)
              TextButton.icon(
                onPressed: () {
                  Navigator.pop(dialogContext);
                  _showPdfDetailsDialog(bill);
                },
                icon: const Icon(
                  Icons.picture_as_pdf_rounded,
                  size: 16,
                  color: red,
                ),
                label: const Text(
                  'View PDF',
                  style: TextStyle(color: charcoal),
                ),
              ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Close', style: TextStyle(color: charcoal)),
            ),
          ],
        );
      },
    );
  }

  Widget detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 12, color: muted),
            ),
          ),
          const SizedBox(width: 10),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: charcoal,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Add and Edit bill form
  Future<void> openBillForm({
    ElectricityBill? bill,
    PickedBillPdf? initialPdf,
  }) async {
    final bool isEditing = bill != null;
    final inferred = initialPdf != null
        ? _inferMonthFromFileName(initialPdf.fileName)
        : (month: '', period: '');

    final result = await showDialog<ElectricityBill>(
      context: context,
      builder: (_) => _BillFormDialog(
        bill: bill,
        initialPdf: initialPdf,
        inferredMonth: inferred.month,
        inferredPeriod: inferred.period,
        onPickPdf: _selectAndValidatePdf,
        formatFileSize: _formatFileSize,
      ),
    );

    if (result != null && mounted) {
      setState(() {
        if (bill != null) {
          final index = bills.indexOf(bill);

          if (index != -1) {
            bills[index] = result;
          }
        } else {
          bills.insert(0, result);
        }
      });

      showMessage(
        isEditing
            ? 'Bill updated successfully'
            : (result.pdfFileName != null
                ? 'PDF bill uploaded successfully'
                : 'Bill added successfully'),
      );
    }
  }

  // Delete bill confirmation
  void deleteBill(ElectricityBill bill) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text('Delete Bill?'),
          content: Text(
            'Are you sure you want to delete '
            'the bill for ${bill.month}?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Cancel', style: TextStyle(color: muted)),
            ),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  bills.remove(bill);
                });

                Navigator.pop(dialogContext);

                showMessage('Bill deleted successfully');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: red,
                foregroundColor: Colors.white,
                elevation: 0,
              ),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  // Monthly bill history
  Widget buildBillHistory() {
    final records = filteredBills;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Expanded(
              child: Text(
                'Monthly Bill History',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: charcoal,
                ),
              ),
            ),

            Text(
              '${records.length} records',
              style: const TextStyle(fontSize: 11, color: muted),
            ),
          ],
        ),

        const SizedBox(height: 12),

        if (records.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 40),
            child: Center(
              child: Column(
                children: [
                  Icon(Icons.receipt_long_outlined, size: 45, color: muted),
                  SizedBox(height: 10),
                  Text('No bills found', style: TextStyle(color: muted)),
                ],
              ),
            ),
          )
        else
          ...records.map(
            (bill) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: buildBillCard(bill),
            ),
          ),
      ],
    );
  }

  // Bottom navigation
  Widget buildBottomNavigation() {
    return NavigationBar(
      height: 66,
      backgroundColor: Colors.white,
      indicatorColor: const Color(0xFFFFEDB5),
      selectedIndex: 1,
      onDestinationSelected: (index) {
        if (index == 1) return;

        if (widget.onNavigate != null) {
          widget.onNavigate!(index);
        } else {
          const pages = ['Home', 'Bills', 'Insights', 'Assistant', 'Profile'];

          showMessage('${pages[index]} page');
        }
      },
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
        NavigationDestination(
          icon: Icon(Icons.receipt_long_outlined),
          selectedIcon: Icon(Icons.receipt_long),
          label: 'Bills',
        ),
        NavigationDestination(
          icon: Icon(Icons.insights_outlined),
          label: 'Insights',
        ),
        NavigationDestination(
          icon: Icon(Icons.smart_toy_outlined),
          label: 'Assistant',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline),
          label: 'Profile',
        ),
      ],
    );
  }

  // Main Bills Screen
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,

      body: SafeArea(
        child: Column(
          children: [
            buildHeader(),

            const Divider(height: 1, color: border),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildActionButtons(),

                    const SizedBox(height: 14),

                    buildSummaryCards(),

                    const SizedBox(height: 14),

                    buildSearchBar(),

                    const SizedBox(height: 18),

                    buildBillHistory(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: widget.showBottomNav ? buildBottomNavigation() : null,
    );
  }
}

class _BillFormDialog extends StatefulWidget {
  final ElectricityBill? bill;
  final PickedBillPdf? initialPdf;
  final String inferredMonth;
  final String inferredPeriod;
  final Future<PickedBillPdf?> Function() onPickPdf;
  final String Function(int bytes) formatFileSize;

  const _BillFormDialog({
    required this.bill,
    required this.initialPdf,
    required this.inferredMonth,
    required this.inferredPeriod,
    required this.onPickPdf,
    required this.formatFileSize,
  });

  @override
  State<_BillFormDialog> createState() => _BillFormDialogState();
}

class _BillFormDialogState extends State<_BillFormDialog> {
  static const Color cream = Color(0xFFF5F2E8);
  static const Color yellow = Color(0xFFF5C842);
  static const Color charcoal = Color(0xFF292638);
  static const Color lavender = Color(0xFFF0E7F7);
  static const Color muted = Color(0xFF77727F);
  static const Color border = Color(0xFFE8E3D8);
  static const Color red = Color(0xFFE94B55);

  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _monthController;
  late final TextEditingController _periodController;
  late final TextEditingController _amountController;
  late final TextEditingController _unitsController;
  late final TextEditingController _paidDateController;

  late String _selectedStatus;
  PickedBillPdf? _attachedPdf;

  bool get _isEditing => widget.bill != null;

  @override
  void initState() {
    super.initState();
    final bill = widget.bill;
    _monthController = TextEditingController(
      text: bill?.month ?? widget.inferredMonth,
    );
    _periodController = TextEditingController(
      text: bill?.period ?? widget.inferredPeriod,
    );
    _amountController = TextEditingController(
      text: bill?.amount.toString() ?? '',
    );
    _unitsController = TextEditingController(
      text: bill?.units.toString() ?? '',
    );
    _paidDateController = TextEditingController(text: bill?.paidDate ?? '');
    _selectedStatus = bill?.status ?? 'Pending';
    _attachedPdf =
        widget.initialPdf ??
        (bill?.pdfFileName != null
            ? PickedBillPdf(
                fileName: bill!.pdfFileName!,
                sizeBytes: bill.pdfSizeBytes ?? 0,
                filePath: bill.pdfFilePath,
                bytes: bill.pdfBytes,
              )
            : null);
  }

  @override
  void dispose() {
    _monthController.dispose();
    _periodController.dispose();
    _amountController.dispose();
    _unitsController.dispose();
    _paidDateController.dispose();
    super.dispose();
  }

  Widget _billInput({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    bool numeric = false,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: numeric
          ? const TextInputType.numberWithOptions(decimal: true)
          : TextInputType.text,
      style: const TextStyle(fontSize: 13, color: charcoal),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, size: 19, color: muted),
        filled: true,
        fillColor: cream,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: yellow),
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Please enter $label';
        }
        if (numeric) {
          final number = double.tryParse(value.trim());
          if (number == null || !number.isFinite || number < 0) {
            return 'Enter a valid positive number';
          }
        }
        return null;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text(
        _isEditing
            ? 'Edit Bill'
            : (_attachedPdf != null ? 'Upload PDF Bill' : 'Add New Bill'),
        style: const TextStyle(fontWeight: FontWeight.bold, color: charcoal),
      ),
      content: SizedBox(
        width: 340,
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: _attachedPdf != null ? lavender : cream,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: border),
                  ),
                  child: _attachedPdf == null
                      ? Row(
                          children: [
                            const Icon(
                              Icons.picture_as_pdf_outlined,
                              size: 20,
                              color: muted,
                            ),
                            const SizedBox(width: 8),
                            const Expanded(
                              child: Text(
                                'No PDF bill attached (optional)',
                                style: TextStyle(fontSize: 11, color: muted),
                              ),
                            ),
                            TextButton(
                              onPressed: () async {
                                final picked = await widget.onPickPdf();
                                if (picked != null && mounted) {
                                  setState(() {
                                    _attachedPdf = picked;
                                  });
                                }
                              },
                              child: const Text(
                                'Attach PDF',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: charcoal,
                                ),
                              ),
                            ),
                          ],
                        )
                      : Row(
                          children: [
                            const Icon(
                              Icons.picture_as_pdf_rounded,
                              size: 20,
                              color: red,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    _attachedPdf!.fileName,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color: charcoal,
                                    ),
                                  ),
                                  Text(
                                    widget.formatFileSize(
                                      _attachedPdf!.sizeBytes,
                                    ),
                                    style: const TextStyle(
                                      fontSize: 10,
                                      color: muted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              tooltip: 'Replace PDF',
                              visualDensity: VisualDensity.compact,
                              onPressed: () async {
                                final picked = await widget.onPickPdf();
                                if (picked != null && mounted) {
                                  setState(() {
                                    _attachedPdf = picked;
                                  });
                                }
                              },
                              icon: const Icon(
                                Icons.swap_horiz_rounded,
                                size: 18,
                                color: charcoal,
                              ),
                            ),
                            IconButton(
                              tooltip: 'Remove PDF',
                              visualDensity: VisualDensity.compact,
                              onPressed: () {
                                setState(() {
                                  _attachedPdf = null;
                                });
                              },
                              icon: const Icon(
                                Icons.close,
                                size: 18,
                                color: muted,
                              ),
                            ),
                          ],
                        ),
                ),
                const SizedBox(height: 12),
                _billInput(
                  controller: _monthController,
                  label: 'Billing Month',
                  hint: 'March 2026',
                  icon: Icons.calendar_month_outlined,
                ),
                const SizedBox(height: 12),
                _billInput(
                  controller: _periodController,
                  label: 'Billing Period',
                  hint: '01 Mar - 31 Mar',
                  icon: Icons.date_range_outlined,
                ),
                const SizedBox(height: 12),
                _billInput(
                  controller: _amountController,
                  label: 'Bill Amount (₹)',
                  hint: '2480',
                  icon: Icons.currency_rupee,
                  numeric: true,
                ),
                const SizedBox(height: 12),
                _billInput(
                  controller: _unitsController,
                  label: 'Units Consumed (kWh)',
                  hint: '312',
                  icon: Icons.bolt_outlined,
                  numeric: true,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: _selectedStatus,
                  decoration: InputDecoration(
                    labelText: 'Payment Status',
                    filled: true,
                    fillColor: cream,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'Paid', child: Text('Paid')),
                    DropdownMenuItem(value: 'Pending', child: Text('Pending')),
                  ],
                  onChanged: (value) {
                    setState(() {
                      _selectedStatus = value!;
                    });
                  },
                ),
                if (_selectedStatus == 'Paid') ...[
                  const SizedBox(height: 12),
                  _billInput(
                    controller: _paidDateController,
                    label: 'Payment Date',
                    hint: '04 Apr 2026',
                    icon: Icons.event_available,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel', style: TextStyle(color: muted)),
        ),
        ElevatedButton(
          onPressed: () {
            if (!_formKey.currentState!.validate()) {
              return;
            }
            final newBill = ElectricityBill(
              month: _monthController.text.trim(),
              period: _periodController.text.trim(),
              amount: double.parse(_amountController.text.trim()),
              units: double.parse(_unitsController.text.trim()),
              status: _selectedStatus,
              paidDate: _selectedStatus == 'Paid'
                  ? _paidDateController.text.trim()
                  : '',
              pdfFileName: _attachedPdf?.fileName,
              pdfSizeBytes: _attachedPdf?.sizeBytes,
              pdfFilePath: _attachedPdf?.filePath,
              pdfBytes: _attachedPdf?.bytes,
            );
            Navigator.pop(context, newBill);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: yellow,
            foregroundColor: charcoal,
            elevation: 0,
          ),
          child: Text(_isEditing ? 'Save Changes' : 'Add Bill'),
        ),
      ],
    );
  }
}
