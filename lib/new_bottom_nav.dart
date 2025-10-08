import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

class NewBottomNav extends StatefulWidget {
  const NewBottomNav({super.key});

  @override
  State<NewBottomNav> createState() => _NewBottomNavState();
}

class _NewBottomNavState extends State<NewBottomNav>
    with TickerProviderStateMixin {
  final ValueNotifier<double> indicatorX = ValueNotifier(0);
  final ValueNotifier<double> indicatorScale = ValueNotifier(1.0);
  final ValueNotifier<bool> isBouncing = ValueNotifier(false);
  late AnimationController _animationController;
  late Animation<double> _animation;

  final GlobalKey<_GlassyIndicatorState> indicatorKey = GlobalKey();

  late double totalWidth;
  late double navWidth;
  late double itemWidth;
  late double indicatorWidth;

  int selectedIndex = 0;
  double horizontalPadding = 16;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    totalWidth = MediaQuery.of(context).size.width;
    navWidth = totalWidth * 0.9;

    itemWidth = (navWidth - (horizontalPadding * 2)) / 4;
    indicatorWidth = itemWidth;

    // Set initial center position
    indicatorX.value =
        horizontalPadding + (itemWidth / 2) - (indicatorWidth / 2);
  }

  @override
  void dispose() {
    indicatorX.dispose();
    indicatorScale.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void moveIndicatorTo(int index) {
    final targetX =
        horizontalPadding +
        (index * itemWidth) +
        (itemWidth / 2) -
        (indicatorWidth / 2);

    // Animate the indicator’s ValueNotifier
    _animation =
        Tween<double>(begin: indicatorX.value, end: targetX).animate(
            CurvedAnimation(
              parent: AnimationController(
                vsync: this,
                duration: const Duration(milliseconds: 200),
              )..forward(),
              curve: Curves.easeOutCubic,
            ),
          )
          ..addListener(() {
            indicatorX.value = _animation.value;
          })
          ..addStatusListener((status) {
            if (status == AnimationStatus.completed) {
              indicatorKey.currentState?.triggerBounce();
            }
          });

    setState(() => selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final totalWidth = MediaQuery.sizeOf(context).width * 0.9;
    itemWidth = totalWidth / 4;

    return GestureDetector(
      onTapDown: (_) {
        indicatorScale.value = 1.25;
        isBouncing.value = true;
      },
      onTapUp: (_) {
        indicatorScale.value = 1.0;
        isBouncing.value = false;
      },
      onHorizontalDragStart: (_) {
        indicatorScale.value = 1.25;
        isBouncing.value = true;
      },
      onHorizontalDragUpdate: (details) {
        final double newX = (indicatorX.value + details.delta.dx).clamp(
          0,
          totalWidth - indicatorWidth,
        );
        indicatorX.value = newX;
      },
      onHorizontalDragEnd: (_) {
        // Snap to the nearest item
        final nearestIndex =
            ((indicatorX.value - horizontalPadding) + indicatorWidth / 2) ~/
            itemWidth;

        final snapX =
            horizontalPadding +
            (nearestIndex * itemWidth) +
            (itemWidth / 2) -
            (indicatorWidth / 2);
        indicatorX.value = snapX.clamp(
           horizontalPadding,
          navWidth - horizontalPadding - indicatorWidth,
        );
        // Update selected index
        setState(() => selectedIndex = nearestIndex);

        // Reset scale
        indicatorScale.value = 1.0;

        // Trigger bounce animation
        indicatorKey.currentState?.triggerBounce();
        isBouncing.value = false;
      },
      child: LiquidGlassLayer(
        settings: LiquidGlassSettings(
          ambientStrength: 0.5,
          lightAngle: 0.2 * math.pi,
          glassColor: Colors.white12,
        ),
        child: Stack(
          alignment: Alignment.centerRight,
          children: [
            LiquidGlass.inLayer(
              blur: 3,
              shape: LiquidRoundedSuperellipse(
                borderRadius: const Radius.circular(40),
              ),
              glassContainsChild: false,
              child: Container(
                width: totalWidth,
                height: 65,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    NavBarItem(
                      onTap: () {
                        moveIndicatorTo(0);
                      },
                      label: 'Home',
                      icon: Icons.home_outlined,
                      isActive: selectedIndex == 0,
                    ),
                    NavBarItem(
                      onTap: () {
                        moveIndicatorTo(1);
                      },
                      label: 'Search',
                      icon: Icons.search,
                      isActive: selectedIndex == 1,
                    ),
                    NavBarItem(
                      onTap: () {
                        moveIndicatorTo(2);
                      },
                      label: 'Add',
                      icon: Icons.add,
                      isActive: selectedIndex == 2,
                    ),
                    NavBarItem(
                      onTap: () {
                        moveIndicatorTo(3);
                      },
                      label: 'Profile',
                      icon: Icons.person,
                      isActive: selectedIndex == 3,
                    ),
                  ],
                ),
              ),
            ),
            GlassyIndicator(
              controller: indicatorX,
              indicatorScale: indicatorScale,
              isBouncing: isBouncing,
            ),
          ],
        ),
      ),
    );
  }
}

class NavBarItem extends StatelessWidget {
  const NavBarItem({
    super.key,
    required this.onTap,
    required this.label,
    required this.icon,
    this.isActive = false,
  });

  final VoidCallback onTap;
  final String label;
  final IconData icon;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isActive ? Colors.blue : Colors.black54,
              size: 24,
            ),
            Text(
              label,
              style: TextStyle(
                color: isActive ? Colors.blue : Colors.black54,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//Size indicatorSize = const Size(70, 50);

class GlassyIndicator extends StatefulWidget {
  const GlassyIndicator({
    super.key,
    required this.controller,
    required this.indicatorScale,
    required this.isBouncing,
  });

  final ValueNotifier<double> controller;
  final ValueNotifier<double> indicatorScale;
  final ValueNotifier<bool> isBouncing;

  @override
  State<GlassyIndicator> createState() => _GlassyIndicatorState();
}

class _GlassyIndicatorState extends State<GlassyIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _bounceController;

  @override
  void initState() {
    super.initState();

    _bounceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
      lowerBound: 0,
      upperBound: 1,
    );
  }

  void triggerBounce() {
    _bounceController.forward(from: 0);
  }

  @override
  void dispose() {
    _bounceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double totalWidth = MediaQuery.of(context).size.width;
    double navWidth = totalWidth * 0.9;
    double itemWidth = navWidth / 4;
    double indicatorWidth = itemWidth - 10;

    return ValueListenableBuilder(
      valueListenable: widget.isBouncing,
      builder: (context, isBouncing, child) {
        return ValueListenableBuilder<double>(
          valueListenable: widget.controller,
          builder: (context, x, _) {
            return ValueListenableBuilder<double>(
              valueListenable: widget.indicatorScale,
              builder: (context, indicatorScale, child) {
                return AnimatedBuilder(
                  animation: _bounceController,
                  builder: (context, child) {
                    final bounceOffset =
                        Curves.elasticOut.transform(_bounceController.value) *
                        8;
                    return Positioned(
                      left: x - bounceOffset, // small bounce effect
                      child: AnimatedScale(
                        duration: const Duration(milliseconds: 200),
                        scale: indicatorScale,
                        curve: Curves.easeInOut,
                        child: LiquidGlass(
                          shape: LiquidRoundedSuperellipse(
                            borderRadius: Radius.circular(25),
                          ),
                          settings: LiquidGlassSettings(
                            blend: 30,
                            ambientStrength: 0.5,
                            lightAngle: 0.2 * math.pi,
                            glassColor: isBouncing
                                ? Colors.white12
                                : Colors.black12,
                          ),
                          glassContainsChild: false,
                          child: Container(
                            height: 50,
                            width: indicatorWidth,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(25),
                              //color: Colors.white12,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }
}
