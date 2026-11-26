import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Deposit Approval Flow UI',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        // เปิดใช้งานเมื่อเพิ่ม google_fonts ใน pubspec.yaml
        // textTheme: GoogleFonts.promptTextTheme(),
        fontFamily: 'sans-serif',
      ),
      home: const HomeScreen(),
    );
  }
}

// ==========================================
// โทนสีหลักที่ใช้ร่วมกันทั้งแอป
// ==========================================
class AppColors {
  static const Color primaryBrown = Color(0xFFC27852);
  static const Color lightPeachBg = Color(0xFFFCF3EE);
  static const Color searchBg = Color(0xFFF6F6F6);
  static const Color textDark = Color(0xFF1E1E1E);
  static const Color textGrey = Color(0xFF8E8E93);
  static const Color dividerColor = Color(0xFFF0F0F0);
  static const Color borderColor = Color(0xFFEAEAEA);
  static const Color statusOrange = Color(0xFFFF9500);
  static const Color chipBg = Color(0xFFF2F2F4);
}

// ==========================================
// โมเดลข้อมูลเอกสารอนุมัติคืนเงินมัดจำ
// ==========================================
class DepositRefundDoc {
  final String docNumber;
  final String status;
  final String customerName;
  final String saleOrderDate;
  final double saleOrderAmount;
  final double accumulatedDeposit;
  final double refundAmount;
  final List<String> approvers;

  const DepositRefundDoc({
    required this.docNumber,
    required this.status,
    required this.customerName,
    required this.saleOrderDate,
    required this.saleOrderAmount,
    required this.accumulatedDeposit,
    required this.refundAmount,
    required this.approvers,
  });
}

// ==========================================
// หน้า 1: Home_1
// ==========================================
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const ProfileHeader(),
            const Divider(height: 1, thickness: 1, color: AppColors.dividerColor),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSearchBar(),
                    const SizedBox(height: 24),
                    const Text(
                      'เมนูที่ใช้งานบ่อย',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildFrequentMenus(),
                    const SizedBox(height: 24),
                    const Divider(height: 1, thickness: 1, color: AppColors.dividerColor),
                    const SizedBox(height: 20),
                    const Text(
                      'เมนูหลัก',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 16),
                    MenuCardItem(
                      title: 'ระบบออกใบกำกับภาษีเงินมัดจำ',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SubMenuScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.searchBg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const TextField(
        decoration: InputDecoration(
          hintText: 'ค้นหาเมนูหลัก',
          hintStyle: TextStyle(color: AppColors.textGrey, fontSize: 14),
          prefixIcon: Icon(Icons.search, color: AppColors.primaryBrown, size: 22),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    );
  }

  Widget _buildFrequentMenus() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFrequentItem(
          icon: Icons.inventory_2_outlined,
          label: 'ข้อมูลสินค้า',
          isBlueIcon: false,
          onTap: () {},
        ),
        _buildFrequentItem(
          icon: Icons.bookmark_border_rounded,
          label: 'ขอป้ายราคา',
          isBlueIcon: false,
          onTap: () {},
        ),
        _buildFrequentItem(
          icon: Icons.add_location_alt_outlined,
          label: 'ผูกตำแหน่ง',
          isBlueIcon: false,
          onTap: () {},
        ),
        _buildFrequentItem(
          icon: Icons.bookmark,
          label: 'ตรวจสอบ...',
          isBlueIcon: true,
          onTap: () {},
        ),
      ],
    );
  }

  Widget _buildFrequentItem({
    required IconData icon,
    required String label,
    required bool isBlueIcon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 76,
        child: Column(
          children: [
            Container(
              width: 58,
              height: 58,
              decoration: const BoxDecoration(
                color: AppColors.lightPeachBg,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: isBlueIcon ? const Color(0xFF4A90E2) : AppColors.primaryBrown,
                size: 26,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
                color: AppColors.textDark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// หน้า 2: Home_2 (เมนูย่อย)
// ==========================================
class SubMenuScreen extends StatefulWidget {
  const SubMenuScreen({super.key});

  @override
  State<SubMenuScreen> createState() => _SubMenuScreenState();
}

class _SubMenuScreenState extends State<SubMenuScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const ProfileHeader(),
            const Divider(height: 1, thickness: 1, color: AppColors.dividerColor),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'เมนูย่อย',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 16),
                    MenuCardItem(
                      title: 'อนุมัติขายสั่งพิเศษมัดจำต่ำกว่ากำหนด',
                      onTap: () {
                        // TODO: เชื่อมต่อหน้าอนุมัติขายสั่งพิเศษมัดจำต่ำกว่ากำหนด
                      },
                    ),
                    const SizedBox(height: 14),
                    MenuCardItem(
                      title: 'อนุมัติคืนเงินมัดจำ',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const DepositRefundListScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
          if (index == 0) {
            Navigator.popUntil(context, (route) => route.isFirst);
          }
        },
      ),
    );
  }
}

// ==========================================
// หน้า 3: อนุมัติคืนเงินมัดจำ (UB11/001)
// ==========================================
class DepositRefundListScreen extends StatefulWidget {
  const DepositRefundListScreen({super.key});

  @override
  State<DepositRefundListScreen> createState() => _DepositRefundListScreenState();
}

class _DepositRefundListScreenState extends State<DepositRefundListScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  final List<DepositRefundDoc> _documents = const [
    DepositRefundDoc(
      docNumber: '9100000001',
      status: 'รออนุมัติ',
      customerName: 'ปรียาวดี คงทำ...',
      saleOrderDate: '01/07/2026',
      saleOrderAmount: 100000.00,
      accumulatedDeposit: 70000.00,
      refundAmount: 50000.00,
      approvers: ['DIVISION', 'DIRECTOR MANAGING', 'GENERAL MANAGER', 'ผอ.OPERATION'],
    ),
    DepositRefundDoc(
      docNumber: '9100000002',
      status: 'รออนุมัติ',
      customerName: 'ปรียาวดี คงทำ...',
      saleOrderDate: '01/07/2026',
      saleOrderAmount: 100000.00,
      accumulatedDeposit: 70000.00,
      refundAmount: 50000.00,
      approvers: ['DIVISION', 'DIRECTOR MANAGING', 'GENERAL MANAGER', 'ผอ.OPERATION'],
    ),
    DepositRefundDoc(
      docNumber: '9100000003',
      status: 'รออนุมัติ',
      customerName: 'ปรียาวดี คงทำ...',
      saleOrderDate: '01/07/2026',
      saleOrderAmount: 100000.00,
      accumulatedDeposit: 70000.00,
      refundAmount: 50000.00,
      approvers: ['DIVISION', 'DIRECTOR MANAGING', 'GENERAL MANAGER', 'ผอ.OPERATION'],
    ),
    DepositRefundDoc(
      docNumber: '9100000004',
      status: 'รออนุมัติ',
      customerName: 'ปรียาวดี คงทำ...',
      saleOrderDate: '01/07/2026',
      saleOrderAmount: 100000.00,
      accumulatedDeposit: 70000.00,
      refundAmount: 50000.00,
      approvers: ['DIVISION', 'DIRECTOR MANAGING', 'GENERAL MANAGER', 'ผอ.OPERATION'],
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _formatCurrency(double value) {
    final parts = value.toStringAsFixed(2).split('.');
    final intPart = parts[0].replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]},',
    );
    return '$intPart.${parts[1]}';
  }

  @override
  Widget build(BuildContext context) {
    final filteredDocs = _documents.where((doc) {
      if (_searchQuery.isEmpty) return true;
      return doc.docNumber.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          doc.customerName.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: SafeArea(
        child: Column(
          children: [
            _buildTopAppBar(context),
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
                          'รายการเอกสารรออนุมัติทั้งหมด (${filteredDocs.length})',
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textGrey,
                          ),
                        ),
                        InkWell(
                          borderRadius: BorderRadius.circular(20),
                          onTap: () {
                            // TODO: เปิดตัวกรองรายการเอกสาร
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: AppColors.borderColor),
                            ),
                            child: const Icon(
                              Icons.tune_rounded,
                              size: 18,
                              color: AppColors.textDark,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    ...filteredDocs.map(
                      (doc) => Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: _buildDocumentCard(doc),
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

  Widget _buildTopAppBar(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.chevron_left_rounded, size: 28, color: AppColors.textDark),
            onPressed: () => Navigator.pop(context),
          ),
          const Expanded(
            child: Column(
              children: [
                Text(
                  'อนุมัติคืนเงินมัดจำ',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'UB11/001',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryBrown,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.home_outlined, size: 24, color: AppColors.textDark),
            onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
          ),
        ],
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

  Widget _buildDocumentCard(DepositRefundDoc doc) {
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
          onTap: () {
            // TODO: นำทางไปยังหน้ารายละเอียดเอกสารเลขที่ ${doc.docNumber}
          },
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // แถวที่ 1: เลขที่เอกสาร และสถานะ
                Row(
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
                          decoration: const BoxDecoration(
                            color: AppColors.statusOrange,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          doc.status,
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryBrown,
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
                const SizedBox(height: 10),

                // แถวที่ 2: ชื่อลูกค้า และวันที่ Sale Order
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

                // แถวที่ 3: มูลค่า Sale Order
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'มูลค่า Sale Order:',
                      style: TextStyle(fontSize: 12.5, color: AppColors.textGrey),
                    ),
                    Text(
                      '฿${_formatCurrency(doc.saleOrderAmount)}',
                      style: const TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryBrown,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // แถวที่ 4: กล่องยอดเงินมัดจำสะสม และยอดเงินขอคืน
                Row(
                  children: [
                    Expanded(
                      child: _buildAmountBox(
                        label: 'ยอดเงินมัดจำสะสม',
                        amount: '฿${_formatCurrency(doc.accumulatedDeposit)}',
                        amountColor: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _buildAmountBox(
                        label: 'ยอดเงินขอคืน',
                        amount: '฿${_formatCurrency(doc.refundAmount)}',
                        amountColor: AppColors.primaryBrown,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // แถวที่ 5: ผู้มีสิทธิ์อนุมัติ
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

// ==========================================
// วิดเจ็ตที่ใช้ร่วมกัน (Header, MenuCard, BottomNavBar)
// ==========================================
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(
              color: AppColors.lightPeachBg,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.person_outline_rounded,
              color: AppColors.primaryBrown,
              size: 26,
            ),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'สวัสดี ช่อฟ้า ธนาชัยศิรินนท์ (ก้อย)',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryBrown,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 4),
                Text(
                  '1031710 - ผชช.พัฒนาระบบภายในโฮมม',
                  style: TextStyle(
                    fontSize: 12.5,
                    color: AppColors.textDark,
                    fontWeight: FontWeight.w500,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class MenuCardItem extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const MenuCardItem({
    super.key,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderColor, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                    color: AppColors.lightPeachBg,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.verified_outlined,
                    color: AppColors.primaryBrown,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
                const Icon(
                  Icons.chevron_right_rounded,
                  color: AppColors.textGrey,
                  size: 24,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class AppBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(color: Color(0xFFEEEEEE), width: 1),
        ),
      ),
      child: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: onTap,
        backgroundColor: Colors.white,
        selectedItemColor: AppColors.primaryBrown,
        unselectedItemColor: AppColors.textGrey,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        elevation: 0,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'หน้าแรก',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            activeIcon: Icon(Icons.settings),
            label: 'ตั้งค่า',
          ),
        ],
      ),
    );
  }
}