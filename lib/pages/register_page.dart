// ignore_for_file: prefer_const_constructors

import 'package:animate_do/animate_do.dart';
import 'package:careconnect/components/basic_button.dart';
import 'package:careconnect/pages/home_page.dart';
import 'package:flutter/material.dart';

class RegisterPage extends StatefulWidget {
  final Function()? onTap;
  const RegisterPage({super.key, required this.onTap});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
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
                  const SizedBox(height: 5),

                  // Logo
                  Image.asset('lib/images/cc_logo.png'),

                  // Créons un compte pour vous !
                  Text(
                    'Créons un compte pour vous ! 😉 ',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Color.fromARGB(255, 6, 45, 88),
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Formulaire de connexion
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 25.0),
                    child: Form(
                        child: Column(
                      children: [
                        // Entrez votre nom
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
                            hintText: "Entrez votre nom*",
                            hintStyle: TextStyle(
                                color: Color.fromARGB(255, 153, 155, 156)),
                          ),
                        ),
                        SizedBox(height: 10),

                        // Entrez votre prénom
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
                            hintText: "Entrez votre prénom*",
                            hintStyle: TextStyle(
                                color: Color.fromARGB(255, 153, 155, 156)),
                          ),
                        ),
                        SizedBox(height: 10),

                        // Âge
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
                            hintText: "Âge*",
                            hintStyle: TextStyle(
                                color: Color.fromARGB(255, 153, 155, 156)),
                          ),
                        ),
                        SizedBox(height: 10),

                        // Sexe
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
                            hintText: "Sexe*",
                            hintStyle: TextStyle(
                                color: Color.fromARGB(255, 153, 155, 156)),
                          ),
                        ),
                        SizedBox(height: 10),

                        // Quartier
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
                            hintText: "Quartier*",
                            hintStyle: TextStyle(
                                color: Color.fromARGB(255, 153, 155, 156)),
                          ),
                        ),
                        SizedBox(height: 10),

                        // Ville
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
                            hintText: "Ville*",
                            hintStyle: TextStyle(
                                color: Color.fromARGB(255, 153, 155, 156)),
                          ),
                        ),
                        SizedBox(height: 10),

                        // Téléphone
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
                            hintText: "Téléphone*",
                            hintStyle: TextStyle(
                                color: Color.fromARGB(255, 153, 155, 156)),
                          ),
                        ),
                        SizedBox(height: 10),

                        // Adresse mail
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
                            hintText: "E-mail*",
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
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                  color: Color.fromARGB(255, 50, 185, 204)),
                            ),
                            fillColor: Colors.white,
                            filled: true,
                            hintText: "Mot de passe*",
                            hintStyle: TextStyle(
                                color: Color.fromARGB(255, 153, 155, 156)),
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
                          ),
                        ),
                        SizedBox(height: 10),

                        // Confirm password field
                        TextFormField(
                          obscureText: !showPassword,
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
                            hintText: "Confirmer*",
                            hintStyle: TextStyle(
                                color: Color.fromARGB(255, 153, 155, 156)),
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
                          ),
                        ),
                        SizedBox(height: 20),

                        // Sign In Button
                        BasicButton(
                          text: 'S\'inscrire',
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
                              'J\'ai déjà un compte ?',
                              style: TextStyle(
                                color: Color.fromARGB(255, 6, 45, 88),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 25),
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
