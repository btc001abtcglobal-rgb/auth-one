// import 'package:flutter/material.dart';

// class StatItem extends StatelessWidget {
//   final String value;
//   final String label;
//   final ColorScheme colorScheme;
//   final bool isSmallScreen;
//   final bool isLargeScreen;

//   const StatItem({
//     required this.value,
//     required this.label,
//     required this.colorScheme,
//     required this.isSmallScreen,
//     required this.isLargeScreen,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Container(
//           padding: const EdgeInsets.all(12),
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             color: colorScheme.primary.withValues(alpha: 0.1),
//             border: Border.all(
//               color: colorScheme.primary.withValues(alpha: 0.2),
//               width: 2,
//             ),
//           ),
//           child: Text(
//             value,
//             style: TextStyle(
//               fontSize: isSmallScreen
//                   ? 14
//                   : isLargeScreen
//                   ? 18
//                   : 16,
//               fontWeight: FontWeight.bold,
//               color: colorScheme.primary,
//             ),
//           ),
//         ),
//         const SizedBox(height: 8),
//         Text(
//           label,
//           style: TextStyle(
//             fontSize: isSmallScreen ? 11 : 12,
//             color: colorScheme.onSurface.withValues(alpha: 0.6),
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//       ],
//     );
//   }
// }
