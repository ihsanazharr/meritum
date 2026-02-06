import 'package:flutter/material.dart';

class WebLayoutWrapper extends StatelessWidget {
  final Widget child;
  final Color? backgroundColor;

  const WebLayoutWrapper({super.key, required this.child, this.backgroundColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: backgroundColor, // Warna background luar (biasanya abu-abu/putih)
      alignment: Alignment.topCenter, // Pastikan konten mulai dari tengah-atas
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: 800, // BATAS LEBAR MAKSIMAL (Seperti Tablet Vertical)
        ),
        child: child,
      ),
    );
  }
}