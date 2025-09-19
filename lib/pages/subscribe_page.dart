// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:careconnect/util/subscription_pack_tile.dart';
import 'package:flutter/material.dart';

class SubscribePage extends StatefulWidget {
  const SubscribePage({super.key});

  @override
  State<SubscribePage> createState() => _SubscribePageState();
}

class _SubscribePageState extends State<SubscribePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(242, 255, 255, 255),
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.arrow_back_ios,
            color: Colors.white,
          ),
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
          child: Padding(
            padding: EdgeInsets.only(left: 10, top: 10, right: 10),
            child: Column(
              children: [
                // Veuillez choisir un plan d'abonnement
                Text(
                  "Veuillez choisir un plan d'abonnement",
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.w500),
                  textAlign: TextAlign.center,
                ),

                // Card of "CC 4 ALL" plan
                SubscriptionPackTile(
                  onTap: () {
                    showModalBottomSheet(
                        context: context,
                        builder: (BuildContext context) {
                          return DraggableScrollableSheet(
                            expand: false,
                            initialChildSize: 0.9,
                            maxChildSize: 1.0,
                            minChildSize: 0.32,
                            builder: (BuildContext context,
                                ScrollController scrollController) {
                              return Container(
                                color: Colors.orange,
                                child: ListView.builder(
                                  controller: scrollController,
                                  itemCount: 25,
                                  itemBuilder:
                                      (BuildContext context, int index) {
                                    return ListTile(
                                      title: Text('Item $index'),
                                    );
                                  },
                                ),
                              );
                            },
                          );
                        });
                  },
                  iconImagePath: 'lib/images/user.png',
                  packTitle: "Pack Individuel",
                  packName: "CareConnect 4 ALL",
                  packPrice: 500,
                ),

                // Card of "CC Family" plan
                SubscriptionPackTile(
                  onTap: () {
                    showModalBottomSheet(
                        context: context,
                        builder: (BuildContext context) {
                          return DraggableScrollableSheet(
                            expand: false,
                            // snap: true,
                            initialChildSize: 0.5,
                            maxChildSize: 0.95,
                            minChildSize: 0.32,
                            // snapSizes: [60, 0.5],
                            builder: (BuildContext context,
                                    ScrollController scrollControler) =>
                                SingleChildScrollView(
                              child: SafeArea(
                                  child: SizedBox(
                                // height: 100,
                                // width: double.infinity,
                                child: Text(
                                    'Lorem Ipsum is simply dummy text of the printing\n'
                                    'and typesetting industry. Lorem Ipsum has been the industry\'s\n'
                                    'standard dummy text ever since the 1500s, when an unknown printer\n'
                                    'took a galley of type and scrambled it to make a type specimen book.\n'
                                    'It has survived not only five centuries, but also the leap into electronic\n'
                                    'typesetting, remaining essentially unchanged. It was popularised in the 1960s\n'
                                    'with the release of Letraset sheets containing Lorem Ipsum passages, and more\n'
                                    'recently with desktop publishing software like Aldus PageMaker including versions\n'
                                    'of Lorem Ipsum.'),
                              )),
                            ),
                          );
                        });
                  },
                  iconImagePath: 'lib/images/family.png',
                  packTitle: 'Pack Famille',
                  packName: 'CareConnect Family',
                  packPrice: 2000,
                ),

                // Card of "CC Business" plan
                SubscriptionPackTile(
                  onTap: () {
                    showModalBottomSheet(
                        context: context,
                        builder: (BuildContext context) {
                          return SafeArea(
                              child: Container(
                            height: 300,
                            width: double.infinity,
                            child: Text('Hello !'),
                          ));
                        });
                  },
                  iconImagePath: 'lib/images/enterprise.png',
                  packTitle: 'Pack Entreprise',
                  packName: 'CareConnect \nBusiness',
                  packPrice: 2000,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
