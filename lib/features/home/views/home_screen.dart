import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:payflixo/features/home/widgets/action_grid.dart';
import 'package:payflixo/features/home/widgets/custom_bottom_nav.dart';
import 'package:payflixo/features/home/widgets/home_header.dart';
import 'package:payflixo/features/home/widgets/services_section.dart';
import 'package:payflixo/features/home/widgets/wallet_section.dart';
import 'package:payflixo/features/home/widgets/home_carousel.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.fromARGB(255, 69, 201, 126),
              Color.fromARGB(255, 14, 39, 25),
            ],
          ),
        ),
        child: Stack(
          children: [
            SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const HomeHeader(),
                    SizedBox(height: 10.h),
                    const HomeCarousel(),
                    SizedBox(height: 25.h),
                    const WalletSection(),
                    SizedBox(height: 25.h),
                    const ActionGrid(),
                    SizedBox(height: 25.h),
                    const ServicesSection(),
                  ],
                ),
              ),
            ),

            const Positioned(
              bottom: 5,
              left: 0,
              right: 0,
              child: CustomBottomNav(),
            ),
          ],
        ),
      ),
    );
  }
}
