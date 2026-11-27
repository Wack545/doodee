class DepositRefundDoc {
  final String docNumber;
  final String docDate;
  final String status;
  final String? rejectReason;
  final String requester;
  final String site;
  final String customerName;
  final String saleOrderDate;
  final double saleOrderAmount;
  final double accumulatedDeposit;
  final double cashAmount;
  final double creditCardAmount;
  final double refundAmount;
  final List<String> approvers;

  const DepositRefundDoc({
    required this.docNumber,
    this.docDate = '09/07/2026',
    required this.status,
    this.rejectReason,
    this.requester = '1072595 วรรณ วิภา',
    this.site = 'อุบลราชธานี',
    required this.customerName,
    required this.saleOrderDate,
    required this.saleOrderAmount,
    required this.accumulatedDeposit,
    this.cashAmount = 30000.00,
    this.creditCardAmount = 40000.00,
    required this.refundAmount,
    required this.approvers,
  });

  DepositRefundDoc copyWith({String? status, String? rejectReason}) {
    return DepositRefundDoc(
      docNumber: docNumber,
      docDate: docDate,
      status: status ?? this.status,
      rejectReason: rejectReason ?? this.rejectReason,
      requester: requester,
      site: site,
      customerName: customerName,
      saleOrderDate: saleOrderDate,
      saleOrderAmount: saleOrderAmount,
      accumulatedDeposit: accumulatedDeposit,
      cashAmount: cashAmount,
      creditCardAmount: creditCardAmount,
      refundAmount: refundAmount,
      approvers: approvers,
    );
  }
}

class FilterResult {
  final String? docDate;
  final String status;

  const FilterResult({this.docDate, required this.status});
}

String formatCurrency(double value) {
  final parts = value.toStringAsFixed(2).split('.');
  final intPart = parts[0].replaceAllMapped(
    RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
    (Match m) => '${m[1]},',
  );
  return '$intPart.${parts[1]}';
}

String formatDate(DateTime date) {
  final dd = date.day.toString().padLeft(2, '0');
  final mm = date.month.toString().padLeft(2, '0');
  final yyyy = date.year.toString();
  return '$dd/$mm/$yyyy';
}

DateTime? parseDate(String? dateStr) {
  if (dateStr == null || dateStr.isEmpty) return null;
  final parts = dateStr.split('/');
  if (parts.length != 3) return null;
  final day = int.tryParse(parts[0]);
  final month = int.tryParse(parts[1]);
  final year = int.tryParse(parts[2]);
  if (day == null || month == null || year == null) return null;
  return DateTime(year, month, day);
}