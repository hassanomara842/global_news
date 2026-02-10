import 'package:flutter/material.dart';
import '../models/source_response.dart';

class SourceWidget extends StatelessWidget {
  final Source source;
  final bool isSelected;

  const SourceWidget({
    super.key,
    required this.source,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        color: isSelected ? Colors.white : Colors.transparent,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: Colors.white,
          width: 2,
        ),
      ),
      child: Text(
        source.name ?? '',
        style: TextStyle(
          color: isSelected ? Colors.black : Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
