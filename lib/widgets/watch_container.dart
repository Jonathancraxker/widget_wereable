import 'package:flutter/material.dart';

class WatchContainer extends StatelessWidget {
  final Widget child;
  final bool isAutenticado;

  const WatchContainer({super.key, required this.child, required this.isAutenticado});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      height: 240,
      decoration: BoxDecoration(
        color: const Color(0xFF16171D),
        shape: BoxShape.circle,
        border: Border.all(
          color: isAutenticado ? Colors.blueAccent : Colors.redAccent, 
          width: 3
        ),
        boxShadow: const [BoxShadow(color: Colors.black54, blurRadius: 8)],
      ),
      padding: const EdgeInsets.all(18),
      child: Center(child: child),
    );
  }
}