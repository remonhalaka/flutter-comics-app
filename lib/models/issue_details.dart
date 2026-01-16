import 'page.dart';

class IssueDetails {
  final int issueId;
  final String title;
  final String description;
  final List<Page> pages;

  IssueDetails({
    required this.issueId,
    required this.title,
    required this.description,
    required this.pages,
  });

  IssueDetails.fromJson(Map<String, dynamic> json)
      : issueId = json['issueId'],
        title = json['title'],
        description = json['description'],
        pages = (json['pages'] as List)
            .map((e) => Page.fromJson(e))
            .toList();
}