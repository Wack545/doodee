import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/app_bottom_nav_bar.dart';
import '../widgets/menu_card_item.dart';
import '../widgets/profile_header.dart';
import 'sub_menu_screen.dart';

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