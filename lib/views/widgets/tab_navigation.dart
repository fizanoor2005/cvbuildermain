import 'package:flutter/material.dart';

class TabNavigation extends StatelessWidget {
  final int selectedIndex;
  final int pressedIndex;
  final Function(int) onTabChanged;
  final Function(int) onTabPressed;

  const TabNavigation({
    super.key,
    required this.selectedIndex,
    required this.pressedIndex,
    required this.onTabChanged,
    required this.onTabPressed,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = constraints.maxWidth;
        final isMobile = screenWidth < 600;
        final isTablet = screenWidth >= 600 && screenWidth < 1200;

        return Container(
          width: _getContainerWidth(screenWidth),
          height: _getContainerHeight(screenWidth),
          margin: _getContainerMargin(screenWidth),
          decoration: BoxDecoration(
            color: const Color(0xffff6900),
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: _buildTabContent(screenWidth, isMobile, isTablet),
        );
      },
    );
  }

  double _getContainerWidth(double screenWidth) {
    if (screenWidth >= 1200) return screenWidth * 0.94;
    if (screenWidth >= 768) return screenWidth * 0.93;
    if (screenWidth >= 600) return screenWidth * 0.92;
    if (screenWidth >= 400) return screenWidth * 0.91;
    return screenWidth * 0.92;
  }

  // 🔹 Main container ki height zyada kar di gayi hai
  double _getContainerHeight(double screenWidth) {
    if (screenWidth >= 1200) return 50;
    if (screenWidth >= 768) return 50;
    if (screenWidth >= 600) return 48;
    if (screenWidth >= 400) return 54;
    return 56;
  }

  EdgeInsets _getContainerMargin(double screenWidth) {
    if (screenWidth >= 1200) return const EdgeInsets.symmetric(horizontal: 0);
    if (screenWidth >= 768) return const EdgeInsets.symmetric(horizontal: 16);
    if (screenWidth >= 600) return const EdgeInsets.symmetric(horizontal: 12);
    return const EdgeInsets.symmetric(horizontal: 8);
  }

  Widget _buildTabContent(double screenWidth, bool isMobile, bool isTablet) {
    if (isMobile) {
      return _buildMobileLayout(screenWidth);
    } else {
      return _buildDesktopTabletLayout(screenWidth, isTablet);
    }
  }

  Widget _buildDesktopTabletLayout(double screenWidth, bool isTablet) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2,vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildTabButton(0, _getButtonText(0, screenWidth), screenWidth, isTablet: isTablet),
          _buildTabButton(1, _getButtonText(1, screenWidth), screenWidth, isTablet: isTablet),
          _buildTabButton(2, _getButtonText(2, screenWidth), screenWidth, isTablet: isTablet),
          _buildTabButton(3, _getButtonText(3, screenWidth), screenWidth, isTablet: isTablet),
        ],
      ),
    );
  }

  Widget _buildMobileLayout(double screenWidth) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          SizedBox(width: _getMobileSpacing(screenWidth)),
          _buildTabButton(0, _getButtonText(0, screenWidth), screenWidth, isMobile: true),
          SizedBox(width: _getMobileSpacing(screenWidth)),
          _buildTabButton(1, _getButtonText(1, screenWidth), screenWidth, isMobile: true),
          SizedBox(width: _getMobileSpacing(screenWidth)),
          _buildTabButton(2, _getButtonText(2, screenWidth), screenWidth, isMobile: true),
          SizedBox(width: _getMobileSpacing(screenWidth)),
          _buildTabButton(3, _getButtonText(3, screenWidth), screenWidth, isMobile: true),
          SizedBox(width: _getMobileSpacing(screenWidth)),
        ],
      ),
    );
  }

  String _getButtonText(int index, double screenWidth) {
    final texts = ['Upload CV', 'Edit Resume', 'Templates', 'Preview'];

    if (screenWidth >= 768) return texts[index];
    if (screenWidth >= 400) {
      switch (index) {
        case 0:
          return 'Upload';
        case 1:
          return 'Edit';
        case 2:
          return 'Templates';
        case 3:
          return 'Preview';
        default:
          return texts[index];
      }
    } else {
      switch (index) {
        case 0:
          return 'Upload';
        case 1:
          return 'Edit';
        case 2:
          return 'Template';
        case 3:
          return 'Preview';
        default:
          return texts[index];
      }
    }
  }

  double _getMobileSpacing(double screenWidth) {
    if (screenWidth >= 400) return 12;
    if (screenWidth >= 350) return 8;
    return 6;
  }

  // 🔹 White selected tab ki height bhi zyada ki gayi hai (Animated effect)
  Widget _buildTabButton(
    int index,
    String text,
    double screenWidth, {
    bool isMobile = false,
    bool isTablet = false,
  }) {
    final isSelected = selectedIndex == index;

    final baseHeight = _getButtonHeight(screenWidth, isMobile);
    final selectedHeight = baseHeight + 10; // selected tab thoda taller
    final baseWidth = _getButtonWidth(screenWidth, isMobile, isTablet);
    final selectedWidth = baseWidth + 10;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTapDown: (_) => onTabPressed(index),
        onTapUp: (_) {
          onTabPressed(-1);
          onTabChanged(index);
        },
        onTapCancel: () => onTabPressed(-1),
        borderRadius: BorderRadius.circular(8),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          height: isSelected ? selectedHeight : baseHeight,
          width: isSelected ? selectedWidth : baseWidth,
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    )
                  ]
                : [],
          ),
          padding: _getButtonPadding(screenWidth, isMobile, isTablet),
          child: Center(
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: _getFontSize(screenWidth, isMobile, isTablet),
                fontFamily: 'Sora',
                fontWeight: FontWeight.w600,
                color: isSelected ? const Color(0xffff6900) : Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }

  double _getButtonHeight(double screenWidth, bool isMobile) {
    if (isMobile) {
      if (screenWidth >= 400) return 38;
      if (screenWidth >= 350) return 36;
      return 34;
    }

    if (screenWidth >= 1200) return 40;
    if (screenWidth >= 768) return 38;
    return 36;
  }

  double _getButtonWidth(double screenWidth, bool isMobile, bool isTablet) {
    if (isMobile) {
      if (screenWidth >= 400) return screenWidth * 0.22;
      if (screenWidth >= 350) return screenWidth * 0.21;
      return screenWidth * 0.20;
    }

    if (isTablet) return screenWidth * 0.22;
    if (screenWidth >= 1200) return 260;
    return screenWidth * 0.23;
  }

  EdgeInsets _getButtonPadding(double screenWidth, bool isMobile, bool isTablet) {
    if (isMobile) {
      if (screenWidth >= 400) return const EdgeInsets.symmetric(horizontal: 8, vertical: 6);
      return const EdgeInsets.symmetric(horizontal: 6, vertical: 4);
    }

    if (isTablet) return const EdgeInsets.symmetric(horizontal: 8, vertical: 6);
    if (screenWidth >= 1200) return const EdgeInsets.symmetric(horizontal: 16, vertical: 8);
    return const EdgeInsets.symmetric(horizontal: 12, vertical: 6);
  }

  double _getFontSize(double screenWidth, bool isMobile, bool isTablet) {
    if (isMobile) {
      if (screenWidth >= 400) return 12;
      if (screenWidth >= 350) return 11;
      return 10;
    }

    if (isTablet) return 12;
    if (screenWidth >= 1200) return 14;
    return 13;
  }
}
