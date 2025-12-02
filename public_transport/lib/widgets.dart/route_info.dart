import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class RouteInfoBar extends StatelessWidget {
  const RouteInfoBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 40, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'RRW',
            style: TextStyle(
              color: Colors.white,
              fontSize: 33,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.7,
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 40, vertical: 6),
            decoration: BoxDecoration(
              color: Color(0xFF00B14F),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Icon(Iconsax.bus, color: Colors.white, size: 16),
                SizedBox(width: 6),
                Text(
                  '1h 23m',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          Text(
            'KRS',
            style: TextStyle(
              color: Colors.white,
              fontSize: 33,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.7,
            ),
          ),
        ],
      ),
    );
  }
}