// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';

class SubscriptionPackTile extends StatelessWidget {
  final Function()? onTap;
  final String iconImagePath;
  final String packTitle;
  final String packName;
  final int packPrice;
  const SubscriptionPackTile(
      {super.key,
      required this.onTap,
      required this.iconImagePath,
      required this.packTitle,
      required this.packName,
      required this.packPrice});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            width: MediaQuery.of(context).size.width,
            padding: EdgeInsets.all(15.0),
            margin: EdgeInsets.only(left: 15, top: 10, right: 18, bottom: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Color.fromARGB(255, 50, 185, 204)),
              boxShadow: const [
                BoxShadow(
                  color: Colors.blueGrey,
                  offset: Offset(0.0, 0.0),
                  blurRadius: 5.0,
                  spreadRadius: 0.0,
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Container(
                  width: 90,
                  height: 96,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                        scale: 9.0, image: AssetImage(iconImagePath)),
                    color: Color(0xfff5f5f5),
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "$packTitle :",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: Color.fromARGB(255, 6, 45, 88),
                      ),
                    ),
                    RichText(
                      softWrap: true,
                      text: TextSpan(
                        text: packName,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: Color.fromARGB(255, 6, 45, 88),
                        ),
                      ),
                    ),
                    Text(
                      '$packPrice FCFA',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.w700,
                        color: Color.fromARGB(255, 50, 185, 204),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
