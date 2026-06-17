import 'package:flutter/material.dart';

class ToggleWedget extends StatefulWidget {
  const ToggleWedget({super.key});

  @override
  State<ToggleWedget> createState() => _ToggleWedgetState();
}

bool ishot = true;

class _ToggleWedgetState extends State<ToggleWedget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        color: Colors.grey[300],
      ),
      child: Row(children: [toggle("Hot", !ishot), toggle("Iced", ishot)]),
    );
  }

  Widget toggle(label, bool selected) {
    return GestureDetector(
      onTap: () {
        setState(() {
          ishot = label == "Hot";
        });
      },
      child: AnimatedContainer(
        curve: Curves.linear,
        padding: EdgeInsets.symmetric(horizontal: 15),
        alignment: Alignment.bottomCenter,
        duration: Duration(milliseconds: 400),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          color: selected ? Colors.grey[300] : Colors.white,
        ),
        child: Padding(padding: const EdgeInsets.all(10.0), child: Text(label)),
      ),
    );
  }
}
