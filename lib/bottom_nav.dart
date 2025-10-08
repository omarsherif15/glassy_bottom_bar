// import 'package:flutter/material.dart';
// import 'package:glass_kit/glass_kit.dart';
// import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

// class BottomNavBar extends StatefulWidget {
//   const BottomNavBar({super.key});

//   @override
//   State<BottomNavBar> createState() => _BottomNavBarState();
// }

// class _BottomNavBarState extends State<BottomNavBar> {
//   int _selectedIndex = 0;

//   static const _items = [
//     {'icon': Icons.home, 'label': 'Home'},
//     {'icon': Icons.search, 'label': 'Search'},
//     {'icon': Icons.add, 'label': 'Add'},
//     {'icon': Icons.person, 'label': 'Profile'},
//   ];

//   @override
//   Widget build(BuildContext context) {
//     final primary = ColorScheme.fromSeed(seedColor: Colors.deepPurple).primary;
//     const unselectedColor = Colors.black;

//     return LiquidGlass(
//       shape: LiquidRoundedSuperellipse(borderRadius: Radius.circular(25)),
//       settings: LiquidGlassSettings(
//         //blend: 30,
//         //glassColor: Colors.white.withValues(alpha: 0.8),
//         lightIntensity: 2,
//         thickness: 30,
//         ambientStrength: 20,
//       ),
//       child: Material(
//         type: MaterialType.transparency,
//         color: Colors.transparent,
//         child: Container(
//           height: 61,
//           margin: const EdgeInsets.all(8.0),
//           alignment: Alignment.center,
//           decoration: BoxDecoration(
//             color: Colors.transparent,
//             borderRadius: BorderRadius.circular(25),
//           ),
//           child: 
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceAround,
//             children: List.generate(_items.length, (index) {
//               final item = _items[index];
//               final isSelected = index == _selectedIndex;

//               return Expanded(
//                 child: InkWell(
//                   enableFeedback: false,
//                   borderRadius: BorderRadius.circular(16),
//                   onTap: () => setState(() => _selectedIndex = index),
//                   child: AnimatedContainer(
//                     duration: const Duration(milliseconds: 180),
//                     padding: const EdgeInsets.symmetric(
//                       vertical: 8,
//                       horizontal: 6,
//                     ),
//                     decoration: BoxDecoration(
//                       color: isSelected
//                           ? primary.withOpacity(0.12)
//                           : Colors.transparent,
//                       borderRadius: BorderRadius.circular(30),
//                     ),
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Icon(
//                           item['icon'] as IconData,
//                           color: isSelected ? primary : unselectedColor,
//                         ),
//                         const SizedBox(height: 4),
//                         Text(
//                           item['label'] as String,
//                           style: TextStyle(
//                             fontSize: 12,
//                             color: isSelected ? primary : unselectedColor,
//                             fontWeight: isSelected
//                                 ? FontWeight.w600
//                                 : FontWeight.w400,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               );
//             }),
//           ),
//         ),
//       ),
//     );
//   }
// }
