import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'pages/home.dart';
import 'viewmodels/tokencontext.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<TokenContext>(
      create: (BuildContext context) {
        return TokenContext();
      },
      child: MaterialApp(
        title: "Épreuve finale gr02",
        home: Scaffold(
            appBar: AppBar(
              title: const Text("Épreuve finale gr02"),
            ),
            body: const Home()),
      ),
    );
  }
}
