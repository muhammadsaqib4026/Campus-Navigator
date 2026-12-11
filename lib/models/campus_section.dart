
class CampusSection {
  final String id;
  String name;
  final String description;

  CampusSection({
    required this.id,
    required this.name,
    required this.description,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
    };
  }

  factory CampusSection.fromJson(Map<String, dynamic> json) {
    return CampusSection(
      id: json['id'],
      name: json['name'],
      description: json['description'],
    );
  }
}
