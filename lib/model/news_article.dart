class NewsArticle {
  final String title;
  final String source;
  final String date;
  final String imageUrl;
  final String category;
  final bool isVerified;
  final bool isLocalImage;
  final String logoUrl;

  NewsArticle({
    required this.title,
    required this.source,
    required this.date,
    required this.imageUrl,
    required this.category,
    this.isVerified = false,
    this.isLocalImage = true,
    required this.logoUrl,
  });

  factory NewsArticle.fromMap(Map<String, dynamic> data) {
    return NewsArticle(
      title: data['title'] ?? '',
      source: data['source'] ?? '',
      date: data['date'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
      category: data['category'] ?? '',
      isVerified: data['isVerified'] ?? false,
      isLocalImage: data['isLocalImage'] ?? true,
      logoUrl: data['logoUrl'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'source': source,
      'date': date,
      'imageUrl': imageUrl,
      'category': category,
      'isVerified': isVerified,
      'isLocalImage': isLocalImage,
      'logoUrl': logoUrl,
    };
  }
}