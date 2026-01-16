import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'pages/history.dart';
import 'pages/login.dart';
import 'viewmodels/tokencontext.dart';
import 'pages/home.dart';

class MainDrawer extends StatelessWidget {
  const MainDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TokenContext>(builder: (context, tokenContext, child) {
      final isLoggedIn = tokenContext.isLoggedIn();

      return Drawer(
          child: ListView(
        padding: EdgeInsets.zero,
        children: [
          ListTile(
            title: const Text('Home'),
            leading: const Icon(Icons.home),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                  context, MaterialPageRoute(builder: (_) => const Home()));
            },
          ),
          if (!isLoggedIn)
            ListTile(
              title: const Text('Login'),
              leading: const Icon(Icons.login),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const Login()));
              },
            ),
          if (isLoggedIn)
            ListTile(
              title: const Text('History'),
              leading: const Icon(Icons.history),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const History()));
              },
            ),
          if (isLoggedIn)
            ListTile(
              title: const Text('Logout'),
              leading: const Icon(Icons.logout),
              onTap: () {
                Provider.of<TokenContext>(context, listen: false).logout();
                Navigator.pop(context);
                Navigator.pushReplacement(
                    context, MaterialPageRoute(builder: (_) => const Home()));
              },
            ),
        ],
      ));
    });
  }
}
