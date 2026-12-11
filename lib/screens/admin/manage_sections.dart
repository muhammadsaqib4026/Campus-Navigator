
import 'package:material_ui/material_ui.dart';
import '../../services/storage_service.dart';
import '../../data/sample_data.dart';
import '../../models/campus_section.dart';

class ManageSectionsScreen extends StatefulWidget {
  const ManageSectionsScreen({super.key});

  @override
  State<ManageSectionsScreen> createState() =>
      _ManageSectionsScreenState();
}

class _ManageSectionsScreenState extends State<ManageSectionsScreen> {
  final TextEditingController nameController =
      TextEditingController();

  final TextEditingController descriptionController =
      TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  void showSectionDialog({CampusSection? section}) {
    nameController.text = section?.name ?? '';
    descriptionController.text = section?.description ?? '';

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(
            section == null ? 'Add Section' : 'Rename Section',
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Section Name',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  border: OutlineInputBorder(),
                ),
                maxLines: 2,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final name = nameController.text.trim();
                final description =
                    descriptionController.text.trim();

                if (name.isEmpty) return;

                setState(() {
                  if (section == null) {
                    SampleData.sections.add(
                      CampusSection(
                        id: DateTime.now()
                            .microsecondsSinceEpoch
                            .toString(),
                        name: name,
                        description: description,
                      ),
                    );
                  } else {
                    section.name = name;
                  }
                });
                

                Navigator.pop(dialogContext);
              },
              child: Text(section == null ? 'Add' : 'Save'),
            ),
          ],
        );
      },
    );
  }

  void deleteSection(CampusSection section) {
    final hasLocations = SampleData.locations.any(
      (location) => location.sectionId == section.id,
    );

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete Section?'),
          content: Text(
            hasLocations
                ? 'This section contains locations. Delete the section and its locations?'
                : 'Are you sure you want to delete ${section.name}?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                setState(() {
                  SampleData.sections.removeWhere(
                    (item) => item.id == section.id,
                  );

                  SampleData.locations.removeWhere(
                    (location) => location.sectionId == section.id,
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
      appBar: AppBar(
        title: const Text('Manage Sections'),
        backgroundColor: const Color(0xFF142B4D),
        foregroundColor: Colors.white,
      ),
      backgroundColor: const Color(0xFFF5F7FB),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF3478F6),
        foregroundColor: Colors.white,
        onPressed: () => showSectionDialog(),
        child: const Icon(Icons.add),
      ),
      body: SampleData.sections.isEmpty
          ? const Center(
              child: Text('No sections available. Add one!'),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: SampleData.sections.length,
              itemBuilder: (context, index) {
                final section = SampleData.sections[index];

                final locationCount =
                    SampleData.locations
                        .where((location) =>
                            location.sectionId == section.id)
                        .length;

                return Card(
                  color: Colors.white,
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(15),
                    leading: const CircleAvatar(
                      backgroundColor: Color(0xFFEAF1FF),
                      child: Icon(
                        Icons.apartment,
                        color: Color(0xFF3478F6),
                      ),
                    ),
                    title: Text(
                      section.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      '$locationCount locations\n${section.description}',
                    ),
                    isThreeLine: true,
                    trailing: PopupMenuButton<String>(
                      onSelected: (value) {
                        if (value == 'edit') {
                          showSectionDialog(section: section);
                        } else if (value == 'delete') {
                          deleteSection(section);
                        }
                      },
                      itemBuilder: (context) => [
                        const PopupMenuItem(
                          value: 'edit',
                          child: Text('Rename'),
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
