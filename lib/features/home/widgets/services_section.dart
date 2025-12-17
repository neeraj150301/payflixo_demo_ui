import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:payflixo/features/aeps/views/aeps_screen.dart';
import 'package:payflixo/features/dmt/views/dmt_screen.dart';

class ServicesSection extends StatefulWidget {
  const ServicesSection({super.key});

  @override
  State<ServicesSection> createState() => _ServicesSectionState();
}

class _ServicesSectionState extends State<ServicesSection> {
  late PageController _promoController;

  @override
  void initState() {
    super.initState();
    _promoController = PageController(viewportFraction: 0.9);
  }

  @override
  void dispose() {
    _promoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        ClipPath(
          clipper: ServicesNotchClipper(),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12.r),
                topRight: Radius.circular(12.r),
              ),
            ),
            padding: EdgeInsets.fromLTRB(20.w, 40.h, 20.w, 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'All Services',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 15.h),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildTab('Banking Services', isSelected: true),
                      _buildTab('Recharge And Bill Pay', isSelected: false),
                      _buildTab('Tour & Travel', isSelected: false),
                    ],
                  ),
                ),
                SizedBox(height: 20.h),
                _buildServiceGrid(),
                SizedBox(height: 20.h),
                _buildPromoCarousel(),
                SizedBox(height: 60.h),
              ],
            ),
          ),
        ),
        Positioned(
          top: 3.h,
          child: Container(
            width: 20.w,
            height: 2.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(2.r),
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTab(String text, {required bool isSelected}) {
    return Container(
      margin: EdgeInsets.only(right: 10.w),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: isSelected ? Colors.black : Colors.transparent,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.grey,
          fontWeight: FontWeight.w600,
          fontSize: 12.sp,
        ),
      ),
    );
  }

  Widget _buildServiceGrid() {
    final services = [
      {'icon': Icons.fingerprint, 'label': 'AEPS\nAadhaar Pay'},
      {'icon': Icons.atm, 'label': 'MATM'},
      {'icon': Icons.currency_exchange, 'label': 'DMT'},
      {'icon': Icons.credit_card, 'label': 'Credit Card'},
      {'icon': Icons.account_balance_wallet, 'label': 'Account\nOpen'},
      {'icon': Icons.local_atm_rounded, 'label': 'Loan'},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 14.w,
        mainAxisSpacing: 14.h,
        childAspectRatio: 0.85,
      ),
      itemCount: services.length,
      itemBuilder: (context, index) {
        final service = services[index];
        return GestureDetector(
          onTap: () {
            if ((service['label'] as String).contains('AEPS')) {
              Navigator.push(
                context,
                PageRouteBuilder(
                  pageBuilder: (context, animation, secondaryAnimation) =>
                      const AepsScreen(),
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) {
                        return FadeTransition(opacity: animation, child: child);
                      },
                ),
              );
            } else if ((service['label'] as String).contains('DMT')) {
              Navigator.push(
                context,
                PageRouteBuilder(
                  pageBuilder: (context, animation, secondaryAnimation) =>
                      const DmtScreen(),
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) {
                        return FadeTransition(opacity: animation, child: child);
                      },
                ),
              );
            }
          },
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFFE8F5E9),
                  const Color.fromARGB(255, 207, 237, 208),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 50.h,
                  width: 50.h,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Icon(
                    service['icon'] as IconData,
                    color: const Color.fromARGB(255, 138, 182, 138),
                    size: 28.sp,
                  ),
                ),
                SizedBox(height: 12.h),
                Text(
                  service['label'] as String,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPromoCarousel() {
    return SizedBox(
      height: 60.h,
      child: PageView.builder(
        controller: _promoController,
        itemCount: 3,
        padEnds: false,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.only(right: 15.w),
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFFE8F5E9),
                  const Color.fromARGB(255, 207, 237, 208),
                ],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 20.r,
                  backgroundColor: const Color(0xFF4CAF50),
                  child: Icon(
                    Icons.currency_rupee_outlined,
                    color: Colors.amber[700],
                    size: 24.sp,
                  ),
                ),
                SizedBox(width: 15.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Send Your Money',
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        'Customer Can Transfer Amount Across India.',
                        style: TextStyle(fontSize: 8.sp, color: Colors.black87),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class ServicesNotchClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final w = size.width;
    final h = size.height;
    final r = 12.r;
    final rBottom = 20.r;
    final notchW = 60.w;
    final notchH = 10.h;

    final centerX = w / 2;

    final path = Path();

    path.moveTo(0, r);
    path.lineTo(0, 0);
    path.lineTo(r, 0);

    path.lineTo(centerX - notchW / 2, 0);
    path.lineTo(centerX - notchW / 4, notchH);
    path.lineTo(centerX + notchW / 4, notchH);
    path.lineTo(centerX + notchW / 2, 0);

    path.lineTo(w - r, 0);
    path.lineTo(w, 0);
    path.lineTo(w, r);

    /// ─── Right side ───
    path.lineTo(w, h - rBottom);

    /// 🔵 Bottom Right Curve
    path.quadraticBezierTo(w, h, w - rBottom, h);

    /// ─── Bottom ───
    path.lineTo(rBottom, h);

    /// 🔵 Bottom Left Curve
    path.quadraticBezierTo(0, h, 0, h - rBottom);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
