
import 'package:material_ui/material_ui.dart';
import '../../services/storage_service.dart';
import '../../data/sample_data.dart';
import '../../models/campus_location.dart';

class ManageLocationsScreen extends StatefulWidget {
  const ManageLocationsScreen({super.key});

  @override
  State<ManageLocationsScreen> createState() =>
      _ManageLocationsScreenState();
}

class _ManageLocationsScreenState
    extends State<ManageLocationsScreen> {
  final nameController = TextEditingController();
  final buildingController = TextEditingController();
  final floorController = TextEditingController();
  final roomController = TextEditingController();
  final descriptionController = TextEditingController();
  final latitudeController = TextEditingController();
  final longitudeController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    buildingController.dispose();
    floorController.dispose();
    roomController.dispose();
    descriptionController.dispose();
    latitudeController.dispose();
    longitudeController.dispose();
    super.dispose();
  }

  void showLocationDialog({CampusLocation? location}) {
    if (SampleData.sections.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please create a section first.'),
        ),
      );
      return;
    }

    nameController.text = location?.name ?? '';
    buildingController.text = location?.building ?? '';
    floorController.text = location?.floor ?? '';
    roomController.text = location?.roomNumber ?? '';
    descriptionController.text = location?.description ?? '';
    latitudeController.text =
        location?.latitude.toString() ?? '';
    longitudeController.text =
        location?.longitude.toString() ?? '';

    String selectedSectionId =
        location?.sectionId ?? SampleData.sections.first.id;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text(
                location == null
                    ? 'Add Location'
                    : 'Edit Location',
              ),
              content: SizedBox(
                width: 400,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _field(nameController, 'Location Name'),
                      const SizedBox(height: 12),

                      DropdownButtonFormField<String>(
                        initialValue: selectedSectionId,
                        decoration: const InputDecoration(
                          labelText: 'Campus Section',
                          border: OutlineInputBorder(),
                        ),
                        items: SampleData.sections.map((section) {
                          return DropdownMenuItem(
                            value: section.id,
                            child: Text(section.name),
                          );
                        }).toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setDialogState(() {
                              selectedSectionId = value;
                            });
                          }
                        },
                      ),

                      const SizedBox(height: 12),
                      _field(buildingController, 'Building'),
                      const SizedBox(height: 12),
                      _field(floorController, 'Floor'),
                      const SizedBox(height: 12),
                      _field(roomController, 'Room Number'),
                      const SizedBox(height: 12),

                      _field(
                        descriptionController,
                        'Description',
                        maxLines: 3,
                      ),

                      const SizedBox(height: 12),
                      _field(
                        latitudeController,
                        'Latitude',
                        keyboardType: TextInputType.numberWithOptions(
                          decimal: true,
                          signed: true,
                        ),
                      ),

                      const SizedBox(height: 12),
                      _field(
                        longitudeController,
                        'Longitude',
                        keyboardType: TextInputType.numberWithOptions(
                          decimal: true,
                          signed: true,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    final name = nameController.text.trim();
                    final latitude =
                        double.tryParse(latitudeController.text.trim());
                    final longitude =
                        double.tryParse(longitudeController.text.trim());

                    if (name.isEmpty ||
                        latitude == null ||
                        longitude == null ||
                        latitude < -90 ||
                        latitude > 90 ||
                        longitude < -180 ||
                        longitude > 180) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Enter a name and valid coordinates.',
                          ),
                        ),
                      );
                      return;
                    }

                    setState(() {
                      if (location == null) {
                        SampleData.locations.add(
                          CampusLocation(
                            id: DateTime.now()
                                .microsecondsSinceEpoch
                                .toString(),
                            name: name,
                            sectionId: selectedSectionId,
                            building: buildingController.text.trim(),
                            floor: floorController.text.trim(),
                            roomNumber: roomController.text.trim(),
                            description:
                                descriptionController.text.trim(),
                            latitude: latitude,
                            longitude: longitude,
                          ),
                        );
                      } else {
                        location.name = name;
                        location.sectionId = selectedSectionId;
                        location.building =
                            buildingController.text.trim();
                        location.floor = floorController.text.trim();
                        location.roomNumber =
                            roomController.text.trim();
                        location.description =
                            descriptionController.text.trim();
                        location.latitude = latitude;
                        location.longitude = longitude;
                      }
                    });

                    Navigator.pop(dialogContext);
                  },
                  child: Text(location == null ? 'Add' : 'Save'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _field(
    TextEditingController controller,
    String label, {
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
    );
  }

  void deleteLocation(CampusLocation location) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete Location?'),
          content: Text(
            'Are you sure you want to delete ${location.name}?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                setState(() {
                  SampleData.locations.removeWhere(
                    (item) => item.id == location.id,
                  );
                });
              await StorageService.saveData();
              if (!mounted) return;
              Navigator.pop(context);
              
              },
              child: const Text(
                'Delete',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        title: const Text('Manage Locations'),
        backgroundColor: const Color(0xFF142B4D),
        foregroundColor: Colors.white,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF3478F6),
        foregroundColor: Colors.white,
        onPressed: () => showLocationDialog(),
        child: const Icon(Icons.add),
      ),
      body: SampleData.locations.isEmpty
          ? const Center(child: Text('No locations available.'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: SampleData.locations.length,
              itemBuilder: (context, index) {
                final location = SampleData.locations[index];

                final section = SampleData.sections.firstWhere(
                  (item) => item.id == location.sectionId,
                  orElse: () => SampleData.sections.first,
                );

                return Card(
                  color: Colors.white,
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(15),
                    leading: const CircleAvatar(
                      backgroundColor: Color(0xFFEAF1FF),
                      child: Icon(
                        Icons.location_on,
                        color: Color(0xFF3478F6),
                      ),
                    ),
                    title: Text(
                      location.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      '${section.name}\n'
                      '${location.building} • ${location.roomNumber}',
                    ),
                    isThreeLine: true,
                    trailing: PopupMenuButton<String>(
                      onSelected: (value) {
                        if (value == 'edit') {
                          showLocationDialog(location: location);
                        } else if (value == 'delete') {
                          deleteLocation(location);
                        }
                      },
                      itemBuilder: (context) => [
                        const PopupMenuItem(
                          value: 'edit',
                          child: Text('Edit'),
                        ),
                        const PopupMenuItem(
                          value: 'delete',
                          child: Text('Delete'),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
