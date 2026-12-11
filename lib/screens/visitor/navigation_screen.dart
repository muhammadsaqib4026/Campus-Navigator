
import 'package:material_ui/material_ui.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../../models/campus_location.dart';

class NavigationScreen extends StatelessWidget {
  final CampusLocation location;

  const NavigationScreen({
    super.key,
    required this.location,
  });

  // Temporary demonstration starting point.
  // Replace with actual GPS coordinates later.
  static const LatLng startPoint = LatLng(33.74212543268792, 72.78664722459133);

  @override
  Widget build(BuildContext context) {
    final destination = LatLng(
      location.latitude,
      location.longitude,
    );

    // Use manually configured waypoints when available.
    final waypoints = location.routePoints.map((point) {
      return LatLng(
        point['latitude']!,
        point['longitude']!,
      );
    }).toList();

    final routePoints = [
      startPoint,
      ...waypoints,
      destination,
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Campus Navigation'),
      ),
      body: Stack(
        children: [
          FlutterMap(
            options: MapOptions(
              initialCenter: destination,
              initialZoom: 17,
              minZoom: 14,
              maxZoom: 20,
            ),
            children: [
              TileLayer(
                urlTemplate:
                    'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.campus_navigator',
              ),

              PolylineLayer(
                polylines: [
                  Polyline(
                    points: routePoints,
                    strokeWidth: 5,
                    color: const Color(0xFF3478F6),
                  ),
                ],
              ),

              MarkerLayer(
                markers: [
                  Marker(
                    point: startPoint,
                    width: 50,
                    height: 50,
                    child: const Icon(
                      Icons.my_location,
                      color: Colors.green,
                      size: 35,
                    ),
                  ),
                  Marker(
                    point: destination,
                    width: 50,
                    height: 50,
                    child: const Icon(
                      Icons.location_on,
                      color: Colors.red,
                      size: 42,
                    ),
                  ),
                ],
              ),
SafeArea(
  child: ExpandableAttributionLayer(
    alignment: Alignment.bottomRight,
    expandedBuilder: (context) {
      return const Padding(
        padding: EdgeInsets.all(8),
        child: Text(
          '© OpenStreetMap contributors',
        ),
      );
    },
  ),
),
            ],
          ),

          Positioned(
            left: 16,
            right: 16,
            bottom: 20,
            child: Card(
              color: Colors.white,
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'YOUR DESTINATION',
                      style: TextStyle(
                        color: Color(0xFF7B8798),
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      location.name,
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF142B4D),
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      '${location.building} • ${location.floor}',
                      style: const TextStyle(
                        color: Color(0xFF7B8798),
                      ),
                    ),

                    const SizedBox(height: 15),

                    const Row(
                      children: [
                        Icon(
                          Icons.my_location,
                          color: Colors.green,
                          size: 18,
                        ),
                        SizedBox(width: 7),
                        Text('Demo starting point'),
                        Spacer(),
                        Icon(
                          Icons.location_on,
                          color: Colors.red,
                          size: 18,
                        ),
                        SizedBox(width: 5),
                        Text('Destination'),
                      ],
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      'Illustrative route preview',
                      style: TextStyle(
                        color: Color(0xFF3478F6),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
