import 'package:flutter/material.dart';

class CcbyizikareText extends StatelessWidget {
  const CcbyizikareText({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // CareConnect By Izikare
            Text(
              "CareConnect",
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 50, 185, 204),
              ),
            ),
          ],
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "By Izikare !",
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 6, 45, 88),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
