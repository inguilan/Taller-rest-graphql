class ProviderModel {
  final int id;
  final String name;
  final String category;
  final String bio;
  final String avatarUrl;
  final double rating;

  ProviderModel({required this.id, required this.name, required this.category, required this.bio, required this.avatarUrl, required this.rating});

  factory ProviderModel.fromJson(Map<String, dynamic> json) => ProviderModel(
        id: json['id'] as int,
        name: json['name'] as String,
        category: json['category'] as String,
        bio: json['bio'] as String,
        avatarUrl: json['avatarUrl'] as String,
        rating: (json['rating'] as num).toDouble(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'category': category,
        'bio': bio,
        'avatarUrl': avatarUrl,
        'rating': rating,
      };
}
