import 'package:flutter/material.dart';
import '../models/deposit_refund_doc.dart';
import '../theme/app_colors.dart';
import '../widgets/approval_sub_app_bar.dart';
import '../widgets/document_filter_bottom_sheet.dart';
import 'deposit_refund_detail_screen.dart';

class DepositRefundListScreen extends StatefulWidget {
  const DepositRefundListScreen({super.key});

  @override
  State<DepositRefundListScreen> createState() => _DepositRefundListScreenState();
}

class _DepositRefundListScreenState extends State<DepositRefundListScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String? _selectedDocDate;
  String _selectedStatusFilter = 'ทั้งหมด';

  final List<DepositRefundDoc> _documents = [
    const DepositRefundDoc(
      docNumber: '9100000001',
      docDate: '09/07/2026',
      status: 'รออนุมัติ',
      requester: '1072595 วรรณ วิภา',
      site: 'อุบลราชธานี',
      customerName: 'ปรียาวดี คงทำดี',
      saleOrderDate: '01/07/2026',
      saleOrderAmount: 100000.00,
      accumulatedDeposit: 70000.00,
      cashAmount: 30000.00,
      creditCardAmount: 40000.00,
      refundAmount: 50000.00,
      approvers: ['DIVISION', 'DIRECTOR MANAGING', 'GENERAL MANAGER', 'ผอ.OPERATION'],
    ),
    const DepositRefundDoc(
      docNumber: '9100000002',
      docDate: '09/07/2026',
      status: 'อนุมัติแล้ว',
      requester: '1072595 วรรณ วิภา',
      site: 'อุบลราชธานี',
      customerName: 'ปรียาวดี คงทำดี',
      saleOrderDate: '01/07/2026',
      saleOrderAmount: 100000.00,
      accumulatedDeposit: 70000.00,
      cashAmount: 30000.00,
      creditCardAmount: 40000.00,
      refundAmount: 50000.00,
      approvers: ['DIVISION', 'DIRECTOR MANAGING', 'GENERAL MANAGER', 'ผอ.OPERATION'],
    ),
    const DepositRefundDoc(
      docNumber: '9100000003',
      docDate: '09/07/2026',
      status: 'ไม่อนุมัติ',
      rejectReason: 'เหตุผล 2',
      requester: '1072595 วรรณ วิภา',
      site: 'อุบลราชธานี',
      customerName: 'ปรียาวดี คงทำดี',
      saleOrderDate: '01/07/2026',
      saleOrderAmount: 100000.00,
      accumulatedDeposit: 70000.00,
      cashAmount: 30000.00,
      creditCardAmount: 40000.00,
      refundAmount: 50000.00,
      approvers: ['DIVISION', 'DIRECTOR MANAGING', 'GENERAL MANAGER', 'ผอ.OPERATION'],
    ),
    const DepositRefundDoc(
      docNumber: '9100000004',
      docDate: '09/07/2026',
      status: 'รออนุมัติ',
      requester: '1072595 วรรณ วิภา',
      site: 'อุบลราชธานี',
      customerName: 'ปรียาวดี คงทำดี',
      saleOrderDate: '01/07/2026',
      saleOrderAmount: 100000.00,
      accumulatedDeposit: 70000.00,
      cashAmount: 30000.00,
      creditCardAmount: 40000.00,
      refundAmount: 50000.00,
      approvers: ['DIVISION', 'DIRECTOR MANAGING', 'GENERAL MANAGER', 'ผอ.OPERATION'],
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _listSummaryLabel(int count) {
    switch (_selectedStatusFilter) {
      case 'อนุมัติแล้ว':
        return 'รายการเอกสารอนุมัติแล้วทั้งหมด ($count)';
      case 'ไม่อนุมัติ':
        return 'รายการเอกสารไม่อนุมัติทั้งหมด ($count)';
      case 'รออนุมัติ':
        return 'รายการเอกสารรออนุมัติทั้งหมด ($count)';
      default:
        return 'รายการเอกสารทั้งหมด ($count)';
    }
  }

  Future<void> _openDocumentDetail(DepositRefundDoc doc) async {
    final index = _documents.indexOf(doc);
    if (index == -1) return;

    final updatedDoc = await Navigator.push<DepositRefundDoc>(
      context,
      MaterialPageRoute(
        builder: (context) => DepositRefundDetailScreen(doc: _documents[index]),
      ),
    );

    if (updatedDoc != null && mounted) {
      setState(() {
        _documents[index] = updatedDoc;
      });
    }
  }

  Future<void> _openFilterBottomSheet() async {
    final result = await showModalBottomSheet<FilterResult>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return DocumentFilterBottomSheet(
          initialDate: _selectedDocDate,
          initialStatus: _selectedStatusFilter,
        );
      },
    );

    if (result != null && mounted) {
      setState(() {
        _selectedDocDate = result.docDate;
        _selectedStatusFilter = result.status;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredDocs = _documents.where((doc) {
      final matchesSearch = _searchQuery.isEmpty ||
          doc.docNumber.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          doc.customerName.toLowerCase().contains(_searchQuery.toLowerCase());

      final matchesDate = _selectedDocDate == null ||
          _selectedDocDate!.isEmpty ||
          doc.docDate == _selectedDocDate;

      final matchesStatus =
          _selectedStatusFilter == 'ทั้งหมด' || doc.status == _selectedStatusFilter;

      return matchesSearch && matchesDate && matchesStatus;
    }).toList();

    final hasActiveFilter = _selectedDocDate != null || _selectedStatusFilter != 'ทั้งหมด';

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: SafeArea(
        child: Column(
          children: [
            const ApprovalSubAppBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSearchField(),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          _listSummaryLabel(filteredDocs.length),
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textGrey,
                          ),
                        ),
                        InkWell(
                          borderRadius: BorderRadius.circular(20),
                          onTap: _openFilterBottomSheet,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                            decoration: BoxDecoration(
                              color: hasActiveFilter ? AppColors.lightPeachBg : Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: hasActiveFilter
                                    ? AppColors.filterOrange
                                    : AppColors.borderColor,
                              ),
                            ),
                            child: Icon(
                              Icons.tune_rounded,
                              size: 18,
                              color: hasActiveFilter ? AppColors.filterOrange : AppColors.textDark,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    if (filteredDocs.isEmpty)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: const Color(0xFFEDEAE7)),
                        ),
                        child: Column(
                          children: [
                            const Icon(Icons.inbox_outlined, size: 42, color: AppColors.textGrey),
                            const SizedBox(height: 10),
                            const Text(
                              'ไม่พบรายการเอกสารตามเงื่อนไขที่เลือก',
                              style: TextStyle(fontSize: 14, color: AppColors.textGrey),
                            ),
                            if (hasActiveFilter) ...[
                              const SizedBox(height: 12),
                              TextButton(
                                onPressed: () {
                                  setState(() {
                                    _selectedDocDate = null;
                                    _selectedStatusFilter = 'ทั้งหมด';
                                  });
                                },
                                child: const Text(
                                  'ล้างตัวกรอง',
                                  style: TextStyle(
                                    color: AppColors.filterOrange,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      )
                    else
                      ...filteredDocs.map(
                        (doc) => Padding(
                          padding: const EdgeInsets.only(bottom: 14),
                          child: _buildDocumentCard(
                            doc,
                            onTap: () => _openDocumentDetail(doc),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchField() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEEEEEE)),
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (value) {
          setState(() {
            _searchQuery = value;
          });
        },
        decoration: const InputDecoration(
          hintText: 'ค้นหาเลขที่เอกสาร',
          hintStyle: TextStyle(color: AppColors.textGrey, fontSize: 14),
          prefixIcon: Icon(Icons.search, color: AppColors.primaryBrown, size: 22),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    );
  }

  Widget _buildDocumentCard(DepositRefundDoc doc, {required VoidCallback onTap}) {
    final isApproved = doc.status == 'อนุมัติแล้ว';
    final isRejected = doc.status == 'ไม่อนุมัติ';

    final headerBgColor = isApproved
        ? AppColors.approveHeaderBg
        : isRejected
            ? AppColors.rejectHeaderBg
            : Colors.transparent;

    final dotColor = isApproved
        ? AppColors.approveGreen
        : isRejected
            ? AppColors.rejectRed
            : AppColors.statusOrange;

    final statusTextColor = isApproved
        ? AppColors.approveGreen
        : isRejected
            ? AppColors.rejectRed
            : AppColors.primaryBrown;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEDEAE7)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.025),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.fromLTRB(
                  16,
                  (isApproved || isRejected) ? 12 : 16,
                  16,
                  (isApproved || isRejected) ? 12 : 6,
                ),
                decoration: BoxDecoration(
                  color: headerBgColor,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    RichText(
                      text: TextSpan(
                        style: const TextStyle(fontSize: 14.5, fontFamily: 'sans-serif'),
                        children: [
                          const TextSpan(
                            text: 'เลขที่เอกสาร: ',
                            style: TextStyle(color: AppColors.textGrey),
                          ),
                          TextSpan(
                            text: doc.docNumber,
                            style: const TextStyle(
                              color: AppColors.textDark,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: dotColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          doc.status,
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.bold,
                            color: statusTextColor,
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(
                          Icons.chevron_right_rounded,
                          size: 20,
                          color: AppColors.textGrey,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(
                  16,
                  (isApproved || isRejected) ? 12 : 4,
                  16,
                  16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: RichText(
                            overflow: TextOverflow.ellipsis,
                            text: TextSpan(
                              style: const TextStyle(fontSize: 12.5, fontFamily: 'sans-serif'),
                              children: [
                                const TextSpan(
                                  text: 'ชื่อลูกค้า: ',
                                  style: TextStyle(color: AppColors.textGrey),
                                ),
                                TextSpan(
                                  text: doc.customerName,
                                  style: const TextStyle(
                                    color: AppColors.textDark,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        RichText(
                          text: TextSpan(
                            style: const TextStyle(fontSize: 12, fontFamily: 'sans-serif'),
                            children: [
                              const TextSpan(
                                text: 'วันที่ Sale Order: ',
                                style: TextStyle(color: AppColors.textGrey),
                              ),
                              TextSpan(
                                text: doc.saleOrderDate,
                                style: const TextStyle(
                                  color: AppColors.textDark,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'มูลค่า Sale Order:',
                          style: TextStyle(fontSize: 12.5, color: AppColors.textGrey),
                        ),
                        Text(
                          '฿${formatCurrency(doc.saleOrderAmount)}',
                          style: const TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryBrown,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: _buildAmountBox(
                            label: 'ยอดเงินมัดจำสะสม',
                            amount: '฿${formatCurrency(doc.accumulatedDeposit)}',
                            amountColor: AppColors.textDark,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _buildAmountBox(
                            label: 'ยอดเงินขอคืน',
                            amount: '฿${formatCurrency(doc.refundAmount)}',
                            amountColor: AppColors.primaryBrown,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'ผู้มีสิทธิ์อนุมัติ:',
                      style: TextStyle(fontSize: 12, color: AppColors.textGrey),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: doc.approvers
                          .map(
                            (role) => Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: AppColors.chipBg,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                role,
                                style: const TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF555555),
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAmountBox({
    required String label,
    required String amount,
    required Color amountColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
      decoration: BoxDecoration(
        color: const Color(0xFFFCFCFC),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFF0F0F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 11, color: AppColors.textGrey),
          ),
          const SizedBox(height: 3),
          Text(
            amount,
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.bold,
              color: amountColor,
            ),
          ),
        ],
      ),
    );
  }
}