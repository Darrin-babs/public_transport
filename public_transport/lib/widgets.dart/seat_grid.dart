import 'package:flutter/material.dart';

class SeatGrid extends StatelessWidget {
  final List<String> selectedSeats;

  const SeatGrid({super.key, required this.selectedSeats});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        children: List.generate(20, (index) {
          final seatNumber = 'A${index + 1}';
          final isSelected = selectedSeats.contains(seatNumber);

          return Container(
            width: 48,
            height: 48,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isSelected ? Color(0xFF00B14F) : Colors.white.withOpacity(0.08),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              seatNumber,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          );
        }),
      ),
    );
  }
}