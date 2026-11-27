import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/app_bottom_nav_bar.dart';
import '../widgets/menu_card_item.dart';
import '../widgets/profile_header.dart';
import 'deposit_refund_list_screen.dart';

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