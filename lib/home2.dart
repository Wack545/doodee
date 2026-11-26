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
      title: 'Home Flow UI',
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

// โทนสีหลักที่ใช้ร่วมกันทั้งแอป
class AppColors {
  static const Color primaryBrown = Color(0xFFC27852);
  static const Color lightPeachBg = Color(0xFFFCF3EE);
  static const Color searchBg = Color(0xFFF6F6F6);
  static const Color textDark = Color(0xFF1E1E1E);
  static const Color textGrey = Color(0xFF8E8E93);
  static const Color dividerColor = Color(0xFFF0F0F0);
  static const Color borderColor = Color(0xFFEAEAEA);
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
          // TODO: หากมีหน้าตั้งค่า สามารถนำทางไปหน้าตั้งค่าเมื่อ index == 1 ได้ที่นี่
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
                        // TODO: นำทางไปยังหน้าอนุมัติขายสั่งพิเศษมัดจำต่ำกว่ากำหนด
                      },
                    ),
                    const SizedBox(height: 14),
                    MenuCardItem(
                      title: 'อนุมัติคืนเงินมัดจำ',
                      onTap: () {
                        // TODO: นำทางไปยังหน้าอนุมัติคืนเงินมัดจำ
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
          if (index == 0 && Navigator.canPop(context)) {
            Navigator.pop(context);
          }
        },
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