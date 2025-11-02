class NewsModel {
  final String title;
  final String description;
  final String url;

  NewsModel({
    required this.title,
    required this.description,
    required this.url,
  });

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    return NewsModel(
      title: json['title'] ?? 'Tidak ada judul',
      description: json['description'] ?? 'Tidak ada deskripsi',
      url: json['url'] ?? '',
    );
  }
}
