import 'package:flutter/material.dart';

class QuantityWedget extends StatefulWidget {
  const QuantityWedget({super.key});

  @override
  State<QuantityWedget> createState() => _QuantityWedgetState();
}

class _QuantityWedgetState extends State<QuantityWedget> {
  int num = 1;

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            GestureDetector(
              onTap: () {
                if (num > 1) {
                  setState(() => num--);
                }
              },
              child: const Text(
                '-',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600),
              ),
            ),

            const SizedBox(width: 20),

            SizedBox(
              width: 40, // prevents layout shift when number grows
              child: Text(
                '$num',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            const SizedBox(width: 20),

            GestureDetector(
              onTap: () {
                setState(() => num++);
              },
              child: const Text(
                '+',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
