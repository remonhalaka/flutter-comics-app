import 'dart:developer' as developer;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../maindrawer.dart';
import '../services/api_service.dart';
import '../viewmodels/tokencontext.dart';
import 'history.dart';

class Login extends StatefulWidget {
  const Login({super.key, this.emailOptArg});

  final String? emailOptArg;

  @override
  LoginState createState() => LoginState();
}

class LoginState extends State<Login> {
  final loginFormKey = GlobalKey<FormState>();
  String email = "e2277879@site.com";
  String password = "e2277879";

  final ApiService apiService = ApiService();

  @override
  void initState() {
    super.initState();
    if (widget.emailOptArg != null && widget.emailOptArg!.isNotEmpty) {
      email = widget.emailOptArg!;
    }
  }

  void getToken() async {
    try {
      final token = await apiService.getToken(email, password);
      developer.log("token: $token", name: "debug");

      if (!mounted) return;

      Provider.of<TokenContext>(context, listen: false).setToken(token);
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const History()),
      );
    } catch (e) {
      developer.log("login error: $e", name: "debug");
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            'Mauvais courriel ou mot de passe.',
            style: TextStyle(color: Colors.white),
          ),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text("Login")),
      drawer: const MainDrawer(),
      body: SingleChildScrollView(
        child: Form(
          key: loginFormKey,
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.only(top: 60.0, bottom: 60.0),
                child: Center(
                  child: Icon(Icons.login, size: 50),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: TextFormField(
                  initialValue: email,
                  onChanged: (text) => email = text,
                  validator: (text) {
                    if (text == null || text.isEmpty) {
                      return 'Veuillez entrer un courriel valide';
                    }
                    return null;
                  },
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Email',
                    hintText: 'Enter un courriel valide (ex: e1234567@site.com)',
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15, right: 15, top: 15),
                child: TextFormField(
                  initialValue: password,
                  onChanged: (text) => password = text,
                  validator: (text) {
                    if (text == null || text.isEmpty) {
                      return 'Veuillez entrer un mot de passe valide';
                    }
                    return null;
                  },
                  obscureText: true,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Password',
                    hintText: 'Entrez votre mot de passe',
                  ),
                ),
              ),
              const SizedBox(height: 15),
              FilledButton(
                onPressed: () {
                  if (loginFormKey.currentState!.validate()) {
                    getToken();
                  }
                },
                child: const Text('Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
