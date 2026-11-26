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
      title: 'Home_1 UI',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        // แนะนำให้เพิ่ม google_fonts ใน pubspec.yaml แล้วเปิดใช้งานบรรทัดด้านล่างนี้ครับ
        // textTheme: GoogleFonts.promptTextTheme(),
        fontFamily: 'sans-serif',
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  // โทนสีหลักตามดีไซน์
  final Color primaryBrown = const Color(0xFFC27852);
  final Color lightPeachBg = const Color(0xFFFCF3EE);
  final Color searchBg = const Color(0xFFF6F6F6);
  final Color textDark = const Color(0xFF1E1E1E);
  final Color textGrey = const Color(0xFF8E8E93);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // 1. ส่วนหัวข้อมูลผู้ใช้งาน (Header Profile)
            _buildHeader(),
            const Divider(height: 1, thickness: 1, color: Color(0xFFF0F0F0)),

            // 2. เนื้อหาหลักที่เลื่อนได้ (Scrollable Content)
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ช่องค้นหา
                    _buildSearchBar(),
                    const SizedBox(height: 24),

                    // หัวข้อ: เมนูที่ใช้งานบ่อย
                    Text(
                      'เมนูที่ใช้งานบ่อย',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: textDark,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // รายการเมนูที่ใช้งานบ่อย 4 ปุ่ม
                    _buildFrequentMenus(),
                    const SizedBox(height: 24),

                    const Divider(height: 1, thickness: 1, color: Color(0xFFF0F0F0)),
                    const SizedBox(height: 20),

                    // หัวข้อ: เมนูหลัก
                    Text(
                      'เมนูหลัก',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: textDark,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // การ์ดเมนูหลัก
                    _buildMainMenuCard(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // 3. แถบเมนูด้านล่าง (Bottom Navigation Bar)
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  // Widget ส่วนหัวข้อมูลโปรไฟล์
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: lightPeachBg,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.person_outline_rounded,
              color: primaryBrown,
              size: 26,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'สวัสดี คุณณัฐดนัย (แว๊กกี้)',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: primaryBrown,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  '1031710 - ผชช.พัฒนาระบบภายในโฮมม',
                  style: TextStyle(
                    fontSize: 12.5,
                    color: textDark,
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

  // Widget ช่องค้นหา
  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: searchBg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'ค้นหาเมนูหลัก',
          hintStyle: TextStyle(color: textGrey, fontSize: 14),
          prefixIcon: Icon(Icons.search, color: primaryBrown, size: 22),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    );
  }

  // Widget เมนูที่ใช้งานบ่อย (4 ไอคอน)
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
          icon: Icons.bookmark, // แทนสัญลักษณ์ธง/ป้ายสีฟ้าตามภาพ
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
              decoration: BoxDecoration(
                color: lightPeachBg,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: isBlueIcon ? const Color(0xFF4A90E2) : primaryBrown,
                size: 26,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
                color: textDark,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget การ์ดเมนูหลัก
  Widget _buildMainMenuCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFEAEAEA), width: 1),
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
          onTap: () {
            // ใส่ Action เมื่อกดปุ่ม "ระบบออกใบกำกับภาษีเงินมัดจำ"
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: lightPeachBg,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.verified_outlined,
                    color: primaryBrown,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    'ระบบออกใบกำกับภาษีเงินมัดจำ',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: textDark,
                    ),
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  color: textGrey,
                  size: 24,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Widget แถบเมนูด้านล่าง
  Widget _buildBottomNavBar() {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(color: Color(0xFFEEEEEE), width: 1),
        ),
      ),
      child: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        backgroundColor: Colors.white,
        selectedItemColor: primaryBrown,
        unselectedItemColor: textGrey,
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