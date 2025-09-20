class Character {
  final String id;
  final String name;
  final String image;

  Character({
    required this.id,
    required this.name,
    required this.image,
  });

  factory Character.fromJson(Map<String, dynamic> json) => Character(
        id: (json['id'] ?? '').toString(),
        name: (json['name'] ?? '') as String,
        image: (json['image'] ?? '') as String,
      );
}
