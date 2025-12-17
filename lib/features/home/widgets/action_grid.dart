import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ActionGrid extends StatelessWidget {
  const ActionGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final actions = [
      {'icon': Icons.swap_horiz, 'label': 'Self\nTransfer'},
      {'icon': Icons.add_card, 'label': 'Load\nWallet'},
      {'icon': Icons.credit_card, 'label': 'Top Up'},
      {'icon': Icons.link, 'label': 'Link\nPayment'},
    ];

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Wallet And Fund Transfer',
            style: TextStyle(
              color: Colors.white,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 15.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: actions
                  .map((action) => _buildActionItem(action))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionItem(Map<String, dynamic> action) {
    return Column(
      children: [
        Container(
          width: 50.w,
          height: 50.w,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Icon(
            action['icon'] as IconData,
            color: const Color(0xFF2E8B57),
            size: 24.sp,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          action['label'] as String,
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white, fontSize: 14.sp, height: 1.2),
        ),
      ],
    );
  }
}
