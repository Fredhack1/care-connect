// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:animate_do/animate_do.dart';
import 'package:careconnect/pages/login_or_register_page.dart';
import 'package:flutter/material.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
            ),
            child: Padding(
              padding: EdgeInsets.only(left: 20.0, bottom: 75.0),
              child: FadeInUp(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // LOGO
                    Column(
                      children: [
                        Image.asset(
                          'lib/images/cc_logo.png',
                          width: 400,
                        ),
                      ],
                    ),

                    // Slogan
                    Column(
                      children: [
                        Text(
                          "Votre service de médecine",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: Color.fromARGB(255, 6, 45, 88),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Text(
                          "préventive !",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: Color.fromARGB(255, 6, 45, 88),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 50),

                    // Sign Up Button (S'abonner)
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => LoginOrRegisterPage()));
                      },
                      child: Container(
                        padding: EdgeInsets.all(20.0),
                        // color: Color.fromARGB(255, 50, 185, 204),
                        decoration: BoxDecoration(
                          color: Color.fromARGB(255, 6, 45, 88),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Text(
                          '    Créer un compte    ',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),

                    // Sign In Button (Connexion)
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => LoginOrRegisterPage()));
                      },
                      child: Container(
                        padding: EdgeInsets.all(20.0),
                        // color: Color.fromARGB(255, 50, 185, 204),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Color.fromARGB(255, 6, 45, 88),
                          ),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Text(
                          'Se connecter',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                            color: Color.fromARGB(255, 6, 45, 88),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
