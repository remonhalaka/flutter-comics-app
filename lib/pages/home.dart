import 'dart:developer' as developer;
import 'package:flutter/material.dart';

import '../maindrawer.dart';
import '../models/issue.dart';
import '../services/api_service.dart';
import 'details.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => HomeState();
}

class HomeState extends State<Home> {
  Future<List<Issue>>? issues;
  final ApiService apiService = ApiService();

  @override
  void initState() {
    super.initState();
    issues = apiService.fetchIssues();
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
        title: const Text("Home"),
      ),
      drawer: const MainDrawer(),
      body: FutureBuilder<List<Issue>>(
        future: issues,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            final data = snapshot.data!;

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
                      developer.log("issueId cliqué (home): ${i.issueId}");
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
            return Center(child: Text("Erreur API: ${snapshot.error}"));
          }

          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
