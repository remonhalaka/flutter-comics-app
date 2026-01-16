import 'dart:developer' as developer;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../maindrawer.dart';
import '../models/issue.dart';
import '../services/api_service.dart';
import '../viewmodels/tokencontext.dart';
import 'details.dart';

class History extends StatefulWidget {
  const History({super.key});

  @override
  State<History> createState() => HistoryState();
}

class HistoryState extends State<History> {
  Future<List<Issue>>? history;
  final ApiService apiService = ApiService();
  String token = "";

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    try {
      token = Provider.of<TokenContext>(context, listen: false).token;
    } catch (_) {}

    if (token.isEmpty) {
      final prefs = await SharedPreferences.getInstance();
      token = prefs.getString('token') ?? "";
      if (mounted && token.isNotEmpty) {
        Provider.of<TokenContext>(context, listen: false).setToken(token);
      }
    }

    if (!mounted) return;
    if (token.isEmpty) {
      setState(() {
        history = Future.value([]);
      });
      return;
    }

    setState(() {
      history = apiService.fetchHistory(token: token);
    });
  }

  Widget _comicCover(String url) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(6),
      child: AspectRatio(
        aspectRatio: 2 / 3,
        child: Image.network(
          url,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) =>
              Container(color: Colors.black12, child: const Icon(Icons.image)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text("History"),
      ),
      drawer: const MainDrawer(),
      body: FutureBuilder<List<Issue>>(
        future: history,
        builder: (context, snapshot) {
          if (token.isEmpty) {
            return const Center(child: Text("Connecte-toi pour voir ton historique."));
          }

          if (snapshot.hasData) {
            final data = snapshot.data!;

            if (data.isEmpty) {
              return const Center(child: Text("Historique vide."));
            }

            return Padding(
              padding: const EdgeInsets.all(10),
              child: GridView.builder(
                itemCount: data.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 2 / 3,
                ),
                itemBuilder: (context, index) {
                  final i = data[index];
                  return GestureDetector(
                    onTap: () {
                      developer.log("issueId cliqué (history): ${i.issueId}");
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => DetailsPage(issueId: i.issueId),
                        ),
                      );
                    },
                    child: _comicCover(i.coverUrl),
                  );
                },
              ),
            );
          }

          if (snapshot.hasError) {
            return Center(child: Text("Erreur history: ${snapshot.error}"));
          }

          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
