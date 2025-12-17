import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:payflixo/features/home/widgets/custom_bottom_nav.dart';

class DmtScreen extends StatefulWidget {
  const DmtScreen({super.key});

  @override
  State<DmtScreen> createState() => _DmtScreenState();
}

class _DmtScreenState extends State<DmtScreen> {
  String _transactionType = 'IMPS';
  String _selectedBank = 'Airtel Bank';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Column(
            children: [
              Container(
                padding: EdgeInsets.only(
                  top: MediaQuery.of(context).padding.top + 10.h,
                  bottom: 20.h,
                  left: 20.w,
                  right: 20.w,
                ),
                color: Colors.transparent,
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: EdgeInsets.all(8.r),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF0FDF4),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: ShaderMask(
                          shaderCallback: (bounds) => const LinearGradient(
                            colors: [Color(0xFF1B5E20), Color(0xFF4CAF50)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ).createShader(bounds),
                          child: Icon(
                            Icons.arrow_back,
                            color: Colors.white,
                            size: 20.sp,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 20.w),
                    Text(
                      'Domestic Money Transfer',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFF66BB6A),
                            Color.fromARGB(255, 33, 87, 35),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                        shape: BoxShape.circle,
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(4.r),
                        child: Icon(
                          Icons.person_add_alt_1_rounded,
                          color: Colors.white,
                          size: 20.sp,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildDmtOption(
                      context,
                      'DMT-1',
                      onTap: () => _showDmtBottomSheet(context),
                    ),
                    _buildDmtOption(context, 'DMT-2'),
                    _buildDmtOption(context, 'DMT-3'),
                  ],
                ),
              ),
            ],
          ),

          const Positioned(
            bottom: 5,
            left: 0,
            right: 0,
            child: CustomBottomNav(),
          ),
        ],
      ),
    );
  }

  Widget _buildDmtOption(
    BuildContext context,
    String label, {
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 100.w,
        height: 110.w,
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
              padding: EdgeInsets.all(8.r),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(
                Icons.currency_exchange,
                color: const Color.fromARGB(255, 138, 182, 138),
                size: 24.sp,
              ),
            ),
            SizedBox(height: 10.h),
            Text(
              label,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDmtBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setState) {
            return Container(
              height: MediaQuery.of(context).size.height * 0.50,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(12.r)),
              ),
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 30.w,
                      height: 2.h,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                    ),
                  ),
                  SizedBox(height: 30.h),
                  Text(
                    'DMT-1',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildTextField('Sender Mobile Number'),
                          SizedBox(height: 20.h),
                          Text(
                            'Transaction Type',
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(height: 10.h),
                          Row(
                            children: [
                              _buildCheckboxItem(
                                'IMPS',
                                _transactionType == 'IMPS',
                                (val) =>
                                    setState(() => _transactionType = 'IMPS'),
                              ),
                              SizedBox(width: 20.w),
                              _buildCheckboxItem(
                                'NEFT',
                                _transactionType == 'NEFT',
                                (val) =>
                                    setState(() => _transactionType = 'NEFT'),
                              ),
                            ],
                          ),
                          SizedBox(height: 20.h),
                          Text(
                            'Select Bank',
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(height: 10.h),
                          Row(
                            children: [
                              _buildCheckboxItem(
                                'Airtel Bank',
                                _selectedBank == 'Airtel Bank',
                                (val) => setState(
                                  () => _selectedBank = 'Airtel Bank',
                                ),
                              ),
                              SizedBox(width: 20.w),
                              _buildCheckboxItem(
                                'Fino Bank',
                                _selectedBank == 'Fino Bank',
                                (val) =>
                                    setState(() => _selectedBank = 'Fino Bank'),
                              ),
                            ],
                          ),
                          SizedBox(height: 40.h),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                padding: EdgeInsets.zero,
                                backgroundColor: Colors.black,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30.r),
                                ),
                              ),
                              child: Text(
                                'Search',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 10.h),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildTextField(String hint) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Text(
        hint,
        style: TextStyle(color: Colors.grey.shade600, fontSize: 14.sp),
      ),
    );
  }

  Widget _buildCheckboxItem(
    String label,
    bool isSelected,
    Function(bool?) onChanged,
  ) {
    return Row(
      children: [
        GestureDetector(
          onTap: () => onChanged(!isSelected),
          child: Container(
            width: 20.w,
            height: 20.w,
            decoration: BoxDecoration(
              color: isSelected ? Colors.black : Colors.transparent,
              border: Border.all(
                color: isSelected ? Colors.black : Colors.grey.shade400,
                width: 2,
              ),
              borderRadius: BorderRadius.circular(4.r),
            ),
            child: isSelected
                ? Icon(Icons.check, size: 14.sp, color: Colors.white)
                : null,
          ),
        ),
        SizedBox(width: 8.w),
        Text(
          label,
          style: TextStyle(fontSize: 14.sp, color: Colors.black),
        ),
      ],
    );
  }
}
