import 'dart:developer' as developer;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/issue_details.dart';
import '../services/api_service.dart';
import '../viewmodels/tokencontext.dart';
import '../maindrawer.dart';

class DetailsPage extends StatefulWidget {
  const DetailsPage({super.key, required this.issueId});

  final int issueId;

  @override
  State<DetailsPage> createState() => DetailsPageState();
}

class DetailsPageState extends State<DetailsPage> {
  DetailsPageState();

  Future<IssueDetails>? issue;
  int currentPage = 0;
  String token = "";
  final ApiService apiService = ApiService();

  int _lastSavedPage = -1;

  @override
  void initState() {
    super.initState();
    issue = apiService.fetchDetailsIssue(widget.issueId);
    _initTokenAndCurrentPage();
  }

  Future<void> _initTokenAndCurrentPage() async {
    try {
      token = Provider.of<TokenContext>(context, listen: false).token;
    } catch (_) {
    }

    if (token.isEmpty) {
      final prefs = await SharedPreferences.getInstance();
      token = prefs.getString('token') ?? "";
    }

    if (token.isEmpty) return;

    try {
      final serverPage = await apiService.getCurrentPage(
        issueId: widget.issueId,
        token: token,
      );

      final details = await issue;
      if (!mounted || details == null) return;

      final maxPage = details.pages.isEmpty ? 0 : details.pages.length - 1;
      final safePage = serverPage.clamp(0, maxPage);

      currentPage = safePage;
      _lastSavedPage = safePage;
      setState(() {});
    } catch (e) {
      developer.log('Erreur getCurrentPage: $e');
    }
  }

  Future<void> _saveCurrentPageIfNeeded() async {
    if (token.isEmpty) return;
    if (_lastSavedPage == currentPage) return;
    _lastSavedPage = currentPage;
    try {
      await apiService.setCurrentPage(
        issueId: widget.issueId,
        currentPage: currentPage,
        token: token,
      );
    } catch (e) {
      developer.log('Erreur setCurrentPage: $e');
    }
  }

  void _goToPage(int newPage, int maxPage) {
    final safe = newPage.clamp(0, maxPage);
    if (safe == currentPage) return;
    currentPage = safe;
    setState(() {});
    _saveCurrentPageIfNeeded();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: const Text("Details"),
        ),
        drawer: const MainDrawer(),
        body: SingleChildScrollView(
          child: FutureBuilder<IssueDetails>(
              future: issue,
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  var issuedetails = snapshot.data!;
                  token = Provider.of<TokenContext>(context).token;
                  final maxPage = issuedetails.pages.isEmpty
                      ? 0
                      : issuedetails.pages.length - 1;
                  if (currentPage > maxPage) {
                    currentPage = maxPage;
                  }
                  return Column(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(issuedetails.title,
                            style: const TextStyle(fontSize: 30)),
                        Text("Description: ${issuedetails.description}"),
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            IconButton(
                              iconSize: 36,
                              icon: const Icon(Icons.first_page),
                              onPressed: (currentPage == 0)
                                  ? null
                                  : () {
                                      developer.log('Aller première Page');
                                      _goToPage(0, maxPage);
                                    },
                            ),
                            IconButton(
                              iconSize: 36,
                              icon: const Icon(Icons.navigate_before),
                              onPressed: (currentPage == 0)
                                  ? null
                                  : () {
                                      developer.log('Aller à la page précédente');
                                      if (currentPage > 0) {
                                        _goToPage(currentPage - 1, maxPage);
                                      }
                                    },
                            ),
                            Image.network(
                              issuedetails.pages[currentPage].pageUrl,
                              fit: BoxFit.contain,
                            ),
                            IconButton(
                              iconSize: 36,
                              icon: const Icon(Icons.navigate_next),
                              onPressed: (currentPage ==
                                      issuedetails.pages.length - 1)
                                  ? null
                                  : () {
                                      developer.log('Aller à la page suivante');
                                      if (currentPage <
                                          issuedetails.pages.length - 1) {
                                        _goToPage(currentPage + 1, maxPage);
                                      }
                                    },
                            ),
                            IconButton(
                              iconSize: 36,
                              icon: const Icon(Icons.last_page),
                              onPressed:
                                  (currentPage == issuedetails.pages.length - 1)
                                      ? null
                                      : () {
                                          developer.log('Aller dernière Page');
                                          _goToPage(maxPage, maxPage);
                                        },
                            ),
                          ],
                        )
                      ]);
                } else if (snapshot.hasError) {
                  return Text('${snapshot.error}');
                }

                return const SizedBox(width: 0, height: 0);
              }),
        ));
  }
}
