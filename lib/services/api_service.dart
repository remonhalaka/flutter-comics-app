import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/issue.dart';
import '../models/issue_details.dart';

class ApiService {
  static const String baseUrl = 'https://comicstoreapi.herokuapp.com';

  Future<List<Issue>> fetchIssues() async {
    final response = await http.get(Uri.parse('$baseUrl/issues'));

    if (response.statusCode == 200) {
      Iterable parsedListJson = json.decode(response.body) as List;
      List<Issue> issues = List<Issue>.from(
          parsedListJson.map((i) => Issue.fromJson(i)));
      return issues;
    } else {
      throw Exception('Failed to load issues: ${response.statusCode}');
    }
  }

  Future<IssueDetails> fetchDetailsIssue(int issueId) async {
    final response =
        await http.get(Uri.parse('$baseUrl/issue?issueId=$issueId'));

    if (response.statusCode == 200) {
      return IssueDetails.fromJson(
          jsonDecode(response.body) as Map<String, dynamic>);
    } else {
      throw Exception('Failed to load issue details: ${response.statusCode}');
    }
  }

  Future<String> getToken(String email, String password) async {
    String body =
        jsonEncode(<String, String>{"email": email, "password": password});
    final response = await http.post(Uri.parse('$baseUrl/auth/token'),
        headers: {
          "accept": "application/json",
          "Content-Type": "application/json"
        },
        body: body);

    if (response.statusCode == 200) {
      var decodedJson = jsonDecode(response.body) as Map<String, dynamic>;
      return decodedJson["token"] as String;
    } else {
      throw Exception('Failed to get token: ${response.statusCode}');
    }
  }

  Future<int> getCurrentPage(
      {required int issueId, required String token}) async {
    final response = await http.get(
      Uri.parse('$baseUrl/currentPage?issueId=$issueId'),
      headers: {
        'accept': 'application/json; charset=UTF-8',
        'authorization': 'bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final body = response.body.trim();
      try {
        final decoded = jsonDecode(body);
        if (decoded is Map<String, dynamic> && decoded['currentPage'] != null) {
          return (decoded['currentPage'] as num).toInt();
        }
        if (decoded is num) {
          return decoded.toInt();
        }
      } catch (_) {}
      return int.tryParse(body) ?? 0;
    } else {
      throw Exception('Failed to get currentPage: ${response.statusCode}');
    }
  }

  Future<void> setCurrentPage(
      {required int issueId,
      required int currentPage,
      required String token}) async {
    final response = await http.post(
      Uri.parse(
          '$baseUrl/currentPage?issueId=$issueId&currentPage=$currentPage'),
      headers: {
        'accept': 'application/json; charset=UTF-8',
        'authorization': 'bearer $token',
      },
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to set currentPage: ${response.statusCode}');
    }
  }

  Future<List<Issue>> fetchHistory({required String token}) async {
    final response = await http.get(
      Uri.parse('$baseUrl/history'),
      headers: {
        'accept': 'application/json; charset=UTF-8',
        'authorization': 'bearer $token',
      },
    );

    if (response.statusCode == 200) {
      Iterable parsedListJson = json.decode(response.body) as List;
      return List<Issue>.from(parsedListJson.map((i) => Issue.fromJson(i)));
    } else {
      throw Exception('Failed to load history: ${response.statusCode}');
    }
  }
}
