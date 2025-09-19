// ignore_for_file: prefer_const_constructors

import 'package:animate_do/animate_do.dart';
import 'package:careconnect/pages/subscribe_page.dart';
import 'package:careconnect/util/action_home_tile.dart';
import 'package:careconnect/util/action_modalb_tile.dart';
import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(242, 255, 255, 255),
      appBar: AppBar(
        leading: const Icon(
          Icons.person,
          color: Colors.white,
        ),
        actions: const [
          IconButton(
            onPressed: null,
            icon: Icon(
              Icons.notifications,
              color: Colors.white,
            ),
          ),
        ],
        automaticallyImplyLeading: false,
        backgroundColor: const Color.fromARGB(255, 6, 45, 88),
        title: const Text(
          "CareConnect",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              //Statut d'abonnement
              Container(
                margin: const EdgeInsets.only(
                    left: 15, top: 15, right: 15, bottom: 0),
                child: const Text(
                  "Statut d'abonnement",
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w500,
                    color: Color.fromARGB(255, 6, 45, 88),
                  ),
                ),
              ),

              // Chart of Statut d'abonnement
              Container(
                // width: MediaQuery.maybeDevicePixelRatioOf(context),
                margin: const EdgeInsets.only(left: 15, right: 15, bottom: 15),
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15)),
                child: Row(
                  children: [
                    Column(
                      children: [
                        CircularPercentIndicator(
                          animation: true,
                          animationDuration: 2000,
                          reverse: true,
                          radius: 80,
                          lineWidth: 15,
                          percent: 0.4,
                          progressColor:
                              const Color.fromARGB(255, 50, 185, 204),
                          backgroundColor: const Color.fromARGB(255, 6, 45, 88),
                          circularStrokeCap: CircularStrokeCap.round,
                          center: const Text(
                            'Actif\n 40%',
                            style: TextStyle(fontSize: 30),
                          ),
                        ),
                        Text(
                          "CareConnect 4 ALL",
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.grey.shade800,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 15),
                    FadeInUp(
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          // Date d'activation
                          Text(
                            "• Activé le : ",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                              color: Color.fromARGB(255, 6, 45, 88),
                            ),
                          ),
                          Text(
                            "19-03-2024",
                            style: TextStyle(
                                fontSize: 19,
                                color: Color.fromARGB(255, 50, 185, 204),
                                fontWeight: FontWeight.w500),
                          ),
                          SizedBox(height: 25),

                          // Date d'expiration
                          Text(
                            "• Expire le : ",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                              color: Color.fromARGB(255, 6, 45, 88),
                            ),
                          ),
                          Text(
                            "19-04-2024",
                            style: TextStyle(
                                fontSize: 19,
                                color: Colors.red,
                                fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Action à effectuer => text
              Container(
                margin: const EdgeInsets.only(
                    left: 15, top: 0, right: 15, bottom: 0),
                child: const Text(
                  "Action à effectuer",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: Color.fromARGB(255, 6, 45, 88),
                  ),
                ),
              ),

              // List of Action à effecture

              // Souscrire
              ActionHomeTile(
                iconImagePath: 'lib/images/subscribe.png',
                tileTitle: 'Souscrire',
                tileSubtitle: 'Souscrire à un nouvel \nabonnement',
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    builder: (BuildContext context) {
                      return SafeArea(
                        child: Container(
                          height: 300,
                          decoration: const BoxDecoration(
                            color: Color.fromARGB(241, 240, 239, 239),
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(15),
                              topRight: Radius.circular(15),
                            ),
                          ),
                          child: Column(
                            children: [
                              Container(
                                margin:
                                    const EdgeInsets.only(top: 5, bottom: 20),
                                padding: const EdgeInsets.all(20),
                                width: 50,
                                height: 5,
                                decoration: BoxDecoration(
                                  color: const Color(0xff062d58),
                                  borderRadius: BorderRadius.circular(5),
                                ),
                              ),
                              ActionModalbTile(
                                iconImagePath: 'lib/images/user.png',
                                tileTitle: 'Pour moi',
                                tileSubtitle: 'Soucrire pour moi-même',
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              const SubscribePage()));
                                },
                              ),
                              const SizedBox(height: 10),
                              ActionModalbTile(
                                iconImagePath: 'lib/images/group.png',
                                tileTitle: 'Pour un tiers',
                                tileSubtitle:
                                    'Soucrire pour une tierce \npersonne',
                                onTap: null,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
              const SizedBox(height: 10),

              // Renouveler
              ActionHomeTile(
                iconImagePath: 'lib/images/renewable.png',
                tileTitle: 'Renouveler',
                tileSubtitle: 'Renouveler mon \nabonnement',
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    builder: (BuildContext context) {
                      return SafeArea(
                        child: Container(
                          height: 300,
                          decoration: const BoxDecoration(
                            color: Color.fromARGB(241, 240, 239, 239),
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(15),
                              topRight: Radius.circular(15),
                            ),
                          ),
                          child: Column(
                            children: [
                              Container(
                                margin:
                                    const EdgeInsets.only(top: 5, bottom: 20),
                                padding: const EdgeInsets.all(20),
                                width: 50,
                                height: 5,
                                decoration: BoxDecoration(
                                  color: const Color(0xff062d58),
                                  borderRadius: BorderRadius.circular(5),
                                ),
                              ),
                              ActionModalbTile(
                                iconImagePath: 'lib/images/user_renewable.png',
                                tileTitle: 'Pour moi',
                                tileSubtitle: 'Renouveler pour \nmoi-même',
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              const SubscribePage()));
                                },
                              ),
                              const SizedBox(height: 10),
                              ActionModalbTile(
                                iconImagePath: 'lib/images/group_renewable.png',
                                tileTitle: 'Pour un tiers',
                                tileSubtitle:
                                    'Renouveler pour une \ntierce personne',
                                onTap: null,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
              const SizedBox(height: 10),

              // Changer de plan
              ActionHomeTile(
                iconImagePath: 'lib/images/exchange.png',
                tileTitle: 'Changer de plan',
                tileSubtitle: 'Changer de plan \nd\'abonnement',
                onTap: null,
              ),
              const SizedBox(height: 10),

              // Historiques
              ActionHomeTile(
                iconImagePath: 'lib/images/history.png',
                tileTitle: 'Historiques',
                tileSubtitle: 'Historiques de mes \nabonnements',
                onTap: null,
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
