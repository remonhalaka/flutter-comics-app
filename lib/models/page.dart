class Page {
  final int pageId;
  final String pageUrl;

  Page({
    required this.pageId,
    required this.pageUrl,
  });

  Page.fromJson(Map<String, dynamic> json)
      : pageId = json['pageId'],
        pageUrl = json['pageUrl'];
}