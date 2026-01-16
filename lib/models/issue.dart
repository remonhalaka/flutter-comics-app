class Issue {
  final int issueId;
  final String title;
  final int numero;
  final DateTime pubdate;
  final String coverUrl;

  Issue({
    required this.issueId,
    required this.title,
    required this.numero,
    required this.pubdate,
    required this.coverUrl,
  });

  Issue.fromJson(Map<String, dynamic> json)
      : issueId = json['issueId'],
        title = json['title'],
        numero = json['numero'],
        pubdate = DateTime.parse(json['pubdate']),
        coverUrl = json['coverUrl'];
}