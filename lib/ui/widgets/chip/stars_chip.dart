// Widget to disaply a restaurant stars chip
import 'package:code/ui/theme.dart';
import 'package:flutter/material.dart';

class StarsChip extends StatelessWidget {
  final double stars;
  
  const StarsChip({super.key, this.stars = 0});

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(
        Icons.star,
        size: AppTexts.normal,
      ),
      label: Text(stars.toStringAsFixed(1)),
    );
  }
}