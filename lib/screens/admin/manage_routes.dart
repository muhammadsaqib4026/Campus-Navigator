
import 'package:material_ui/material_ui.dart';
import '../../services/storage_service.dart';
import '../../data/sample_data.dart';
import '../../models/campus_location.dart';

class ManageRoutesScreen extends StatefulWidget {
  const ManageRoutesScreen({super.key});

  @override
  State<ManageRoutesScreen> createState() =>
      _ManageRoutesScreenState();
}

class _ManageRoutesScreenState extends State<ManageRoutesScreen> {
  String? selectedLocationId;

  final latitudeController = TextEditingController();
  final longitudeController = TextEditingController();

  CampusLocation? get selectedLocation {
    for (final location in SampleData.locations) {
      if (location.id == selectedLocationId) {
        return location;
      }
    }
    return null;
  }

  @override
  void initState() {
    super.initState();

    if (SampleData.locations.isNotEmpty) {
      selectedLocationId = SampleData.locations.first.id;
    }
  }

  @override
  void dispose() {
    latitudeController.dispose();
    longitudeController.dispose();
    super.dispose();
  }

Future<void> addWaypoint() async {
  latitudeController.clear();
  longitudeController.clear();

  await showDialog(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        title: const Text('Add Waypoint'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: latitudeController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
                signed: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Latitude',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: longitudeController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
                signed: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Longitude',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              final latitude =
                  double.tryParse(latitudeController.text.trim());
              final longitude =
                  double.tryParse(longitudeController.text.trim());

              if (latitude == null ||
                  longitude == null ||
                  latitude < -90 ||
                  latitude > 90 ||
                  longitude < -180 ||
                  longitude > 180) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Enter valid coordinates.'),
                  ),
                );
                return;
              }

              setState(() {
                selectedLocation!.routePoints.add({
                  'latitude': latitude,
                  'longitude': longitude,
                });
              });

              await StorageService.saveData();

              if (!dialogContext.mounted) return;
              Navigator.pop(dialogContext);
            },
            child: const Text('Add'),
          ),
        ],
      );
    },
  );
}

  Future<void> deleteWaypoint(int index) async {
    setState(() {
      selectedLocation!.routePoints.removeAt(index);
    });
    await StorageService.saveData();
  }

  Future<void> clearRoute() async {
    setState(() {
      selectedLocation!.routePoints.clear();
    });
    await StorageService.saveData();
  }
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        title: const Text('Manage Routes'),
        backgroundColor: const Color(0xFF142B4D),
        foregroundColor: Colors.white,
      ),
      body: SampleData.locations.isEmpty
          ? const Center(
              child: Text('Add a location before managing routes.'),
            )
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: DropdownButtonFormField<String>(
                    initialValue: selectedLocationId,
                    decoration: const InputDecoration(
                      labelText: 'Select Destination',
                      border: OutlineInputBorder(),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    items: SampleData.locations.map((location) {
                      return DropdownMenuItem(
                        value: location.id,
                        child: Text(location.name),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedLocationId = value;
                      });
                    },
                  ),
                ),

                if (selectedLocation != null) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Card(
                      color: Colors.white,
                      child: ListTile(
                        leading: const Icon(
                          Icons.flag,
                          color: Color(0xFF3478F6),
                        ),
                        title: Text(selectedLocation!.name),
                        subtitle: Text(
                          'Destination: '
                          '${selectedLocation!.latitude}, '
                          '${selectedLocation!.longitude}',
                        ),
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Route Waypoints',
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '${selectedLocation!.routePoints.length} points',
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),

                  Expanded(
                    child: selectedLocation!.routePoints.isEmpty
                        ? const Center(
                            child: Text(
                              'No waypoints added yet.\n'
                              'Add points to create a route.',
                              textAlign: TextAlign.center,
                            ),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                            ),
                            itemCount:
                                selectedLocation!.routePoints.length,
                            itemBuilder: (context, index) {
                              final point =
                                  selectedLocation!.routePoints[index];

                              return Card(
                                color: Colors.white,
                                child: ListTile(
                                  leading: CircleAvatar(
                                    backgroundColor:
                                        const Color(0xFFEAF1FF),
                                    child: Text('${index + 1}'),
                                  ),
                                  title: Text(
                                    'Waypoint ${index + 1}',
                                  ),
                                  subtitle: Text(
                                    'Lat: ${point['latitude']}\n'
                                    'Lng: ${point['longitude']}',
                                  ),
                                  isThreeLine: true,
                                  trailing: IconButton(
                                    icon: const Icon(
                                      Icons.delete_outline,
                                      color: Colors.red,
                                    ),
                                    onPressed: () =>
                                        deleteWaypoint(index),
                                  ),
                                ),
                              );
                            },
                          ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed:
                                selectedLocation!.routePoints.isEmpty
                                    ? null
                                    : clearRoute,
                            icon: const Icon(Icons.delete_sweep),
                            label: const Text('Clear Route'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: addWaypoint,
                            icon: const Icon(Icons.add),
                            label: const Text('Add Waypoint'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  const Color(0xFF3478F6),
                              foregroundColor: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
    );
  }
}
