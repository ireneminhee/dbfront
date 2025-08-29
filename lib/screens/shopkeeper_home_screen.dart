import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'upload_photo_screen.dart';

class ShopkeeperHomeScreen extends StatelessWidget {
  const ShopkeeperHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    
    return Scaffold(
      backgroundColor: const Color(0xFFFFFDFB),
      body: SafeArea(
        child: Column(
          children: [
            // 상단 헤더 - 어제 내가 살린 떨이는
            Container(
              width: double.infinity,
              height: screenHeight * 0.15, // 화면 높이의 15%
              decoration: const BoxDecoration(
                color: Color(0xFFD6064E),
              ),
              child: Stack(
                children: [
                  // 메인 텍스트
                  Padding(
                    padding: EdgeInsets.only(left: screenWidth * 0.06),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          '어제 내가 살린 떨이는',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          '100만원',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 40,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // 우측 상단 원화 아이콘
                  Positioned(
                    right: screenWidth * 0.06,
                    top: screenHeight * 0.04,
                    child: SvgPicture.asset(
                      'lib/assets/icons/won.svg',
                      width: screenWidth * 0.17,
                      height: screenWidth * 0.17,
                      colorFilter: const ColorFilter.mode(
                        Colors.white,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            // 상품 추가 버튼
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const UploadPhotoScreen(),
                  ),
                );
              },
              child: Container(
                width: double.infinity,
                height: screenHeight * 0.16, // 화면 높이의 16%
                color: const Color(0xFFFFA600),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      'lib/assets/icons/plus.svg',
                      width: screenWidth * 0.15,
                      height: screenWidth * 0.15,
                      colorFilter: const ColorFilter.mode(
                        Colors.white,
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(width: 20),
                    const Text(
                      '상품 추가',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 48,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            // 상품 그리드
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: GridView.builder(
                  padding: const EdgeInsets.only(bottom: 16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.85,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemCount: 4,
                  itemBuilder: (context, index) {
                    return _buildProductCard();
                  },
                ),
              ),
            ),
            
            // 하단 네비게이션
            Container(
              height: screenHeight * 0.07, // 화면 높이의 7%
              decoration: const BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    offset: Offset(0, -2),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildNavItem('lib/assets/icons/home.svg', true),
                  _buildNavItem('lib/assets/icons/register.svg', false),
                  _buildNavItem('lib/assets/icons/chat.svg', false),
                  _buildNavItem('lib/assets/icons/mypage.svg', false),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // 상품 이미지
          Expanded(
            flex: 3,
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
                image: const DecorationImage(
                  image: AssetImage('lib/assets/img/watermelon.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          // 상품 정보
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 6.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    '고당도 하우스 수박',
                    style: TextStyle(
                      color: Color(0xFF281D1B),
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    '3,500원',
                    style: TextStyle(
                      color: Color(0xFF281D1B),
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(String iconPath, bool isActive) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: SvgPicture.asset(
        iconPath,
        width: 30,
        height: 30,
        colorFilter: ColorFilter.mode(
          isActive ? const Color(0xFFFFA600) : const Color(0xFF757575),
          BlendMode.srcIn,
        ),
      ),
    );
  }
}
