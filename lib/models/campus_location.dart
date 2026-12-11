
class CampusLocation {
  final String id;
  String name;
  String sectionId;
  String building;
  String floor;
  String roomNumber;
  String description;
  double latitude;
  double longitude;
  List<Map<String, double>> routePoints;


CampusLocation({
  required this.id,
  required this.name,
  required this.sectionId,
  required this.building,
  required this.floor,
  required this.roomNumber,
  required this.description,
  required this.latitude,
  required this.longitude,
  List<Map<String, double>>? routePoints,
}) : routePoints = routePoints ?? [];


  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'sectionId': sectionId,
      'building': building,
      'floor': floor,
      'roomNumber': roomNumber,
      'description': description,
      'latitude': latitude,
      'longitude': longitude,
      'routePoints': routePoints,
    };
  }

  factory CampusLocation.fromJson(Map<String, dynamic> json) {
    return CampusLocation(
      id: json['id'],
      name: json['name'],
      sectionId: json['sectionId'],
      building: json['building'],
      floor: json['floor'],
      roomNumber: json['roomNumber'],
      description: json['description'],
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      routePoints: (json['routePoints'] as List?)
              ?.map((point) => Map<String, double>.from(
                    (point as Map).map(
                      (key, value) => MapEntry(
                        key.toString(),
                        (value as num).toDouble(),
                      ),
                    ),
                  ))
              .toList() ??
          [],
    );
  }
}
