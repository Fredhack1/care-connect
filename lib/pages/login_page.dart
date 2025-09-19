// ignore_for_file: prefer_const_constructors

import 'package:animate_do/animate_do.dart';
import 'package:careconnect/components/basic_button.dart';
import 'package:careconnect/pages/home_page.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  final Function()? onTap;
  const LoginPage({super.key, required this.onTap});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool showPassword = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: FadeInDown(
            child: Center(
              child: Column(
                children: [
                  const SizedBox(height: 50),

                  // Logo
                  Image.asset('lib/images/cc_logo.png'),
                  const SizedBox(height: 15),

                  // Content de vous revoir, vous nous avez manquez !
                  Text(
                    'Content de vous revoir ! 😊 ',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Color.fromARGB(255, 6, 45, 88),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Formulaire de connexion
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 25.0),
                    child: Form(
                        child: Column(
                      children: [
                        // Matricul Field
                        TextFormField(
                          decoration: InputDecoration(
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                  color: Color.fromARGB(255, 6, 45, 88)),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                  color: Color.fromARGB(255, 50, 185, 204)),
                            ),
                            fillColor: Colors.white,
                            filled: true,
                            hintText: "Votre Matricule",
                            hintStyle: TextStyle(
                                color: Color.fromARGB(255, 153, 155, 156)),
                          ),
                        ),
                        SizedBox(height: 10),

                        // Password field
                        TextFormField(
                          obscureText: !showPassword,
                          decoration: InputDecoration(
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                  color: Color.fromARGB(255, 6, 45, 88)),
                            ),
                            suffixIcon: showPassword
                                ? IconButton(
                                    icon: const Icon(
                                      Icons.visibility_off,
                                      color: Color.fromARGB(255, 6, 45, 88),
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        showPassword = !showPassword;
                                      });
                                    },
                                  )
                                : IconButton(
                                    icon: const Icon(
                                      Icons.visibility,
                                      color: Color.fromARGB(255, 6, 45, 88),
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        showPassword = !showPassword;
                                      });
                                    },
                                  ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Color.fromARGB(255, 50, 185, 204),
                              ),
                            ),
                            fillColor: Colors.white,
                            filled: true,
                            hintText: "Mot de passe",
                            hintStyle: TextStyle(
                              color: Color.fromARGB(255, 153, 155, 156),
                            ),
                          ),
                        ),
                        SizedBox(height: 10),

                        // Mot de passe oublié ?
                        GestureDetector(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: const [
                              Text(
                                'Mot de passe oublié ?',
                                style: TextStyle(
                                  color: Color.fromARGB(255, 6, 45, 88),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 25),

                        // Sign In Button
                        BasicButton(
                          text: 'Se connecter',
                          color: Color.fromARGB(255, 6, 45, 88),
                          textColor: Colors.white,
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => HomePage()));
                          },
                        ),
                        SizedBox(height: 10),

                        // Je n'ai pas de compte
                        GestureDetector(
                          onTap: widget.onTap,
                          child: Center(
                            child: Text(
                              'Je n\'ai pas de compte ?',
                              style: TextStyle(
                                  color: Color.fromARGB(255, 6, 45, 88),
                                  fontWeight: FontWeight.w500),
                            ),
                          ),
                        )
                      ],
                    )),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
