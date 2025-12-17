import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:payflixo/core/theme/app_theme.dart';

class WalletSection extends StatelessWidget {
  const WalletSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _leftPillWithTriangle(
            icon: Icons.account_balance_wallet_outlined,
            label: 'Prepaid Wallet',
          ),
          _connectorLine(),
          _rightPillWithTriangle(
            icon: Icons.wallet_travel_outlined,
            label: 'Postpaid Wallet',
          ),
        ],
      ),
    );
  }

  Widget _leftPillWithTriangle({
    required IconData icon,
    required String label,
  }) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.centerRight,
      children: [
        _pill(icon: icon, label: label),
        Transform.translate(
          offset: Offset(12.w, 0),
          child: _triangle(right: true),
        ),
      ],
    );
  }

  Widget _rightPillWithTriangle({
    required IconData icon,
    required String label,
  }) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.centerLeft,
      children: [
        Transform.translate(
          offset: Offset(-12.w, 0),
          child: _triangle(right: false),
        ),
        _pill(icon: icon, label: label),
      ],
    );
  }

  Widget _connectorLine() {
    return Container(width: 22.w, height: 2.h, color: Colors.white);
  }

  Widget _pill({required IconData icon, required String label}) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(40.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.all(8.r),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppTheme.primaryGreen,
            ),
            child: Icon(icon, size: 18.sp, color: Colors.white),
          ),
          SizedBox(width: 8.w),
          Text(
            label,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _triangle({required bool right}) {
    return Transform.rotate(
      angle: right ? 0 : 3.1416,
      child: Icon(
        Icons.play_arrow,
        size: 20.sp,
        color: Colors.white,
        textDirection: right ? TextDirection.ltr : TextDirection.rtl,
      ),
    );
  }
}
