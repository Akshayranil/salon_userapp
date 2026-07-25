import 'dart:ui';

import 'package:flutter/material.dart';

Widget iconText(IconData icon, String text) {
  return Row(
    children: [
      Icon(icon, size: 14, color: Colors.white70),
      const SizedBox(width: 4),
      Text(
        text,
        style: const TextStyle(
          color: Colors.white70,
          fontSize: 13,
        ),
      ),
    ],
  );
}

Color getStatusColor(String status) {
  switch (status.toLowerCase()) {
    case 'completed':
      return Colors.green;
    case 'pending':
      return Colors.orange;
    case 'cancelled':
      return Colors.red;
    default:
      return Colors.blueGrey;
  }
}