
import 'package:material_ui/material_ui.dart';
import 'navigation_screen.dart';
import '../../data/sample_data.dart';
import '../../models/campus_location.dart';
import '../../models/campus_section.dart';

class VisitorHomeScreen extends StatefulWidget {
  const VisitorHomeScreen({super.key});

  @override
  State<VisitorHomeScreen> createState() => _VisitorHomeScreenState();
}

class _VisitorHomeScreenState extends State<VisitorHomeScreen> {
  final TextEditingController searchController = TextEditingController();

  String selectedSectionId = 'all';

  List<CampusLocation> get filteredLocations {
    final query = searchController.text.toLowerCase();

    return SampleData.locations.where((location) {
      final matchesSection = selectedSectionId == 'all' ||
          location.sectionId == selectedSectionId;

      final matchesSearch = location.name.toLowerCase().contains(query) ||
          location.building.toLowerCase().contains(query) ||
          location.roomNumber.toLowerCase().contains(query) ||
          location.description.toLowerCase().contains(query);

      return matchesSection && matchesSearch;
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Campus Navigator',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Explore your campus',
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
                color: Color(0xFF142B4D),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Find classrooms, laboratories and facilities.',
              style: TextStyle(
                color: Color(0xFF7B8798),
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 24),

            // Search bar
            TextField(
              controller: searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Search rooms, buildings...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: searchController.text.isNotEmpty
                    ? IconButton(
                        onPressed: () {
                          searchController.clear();
                          setState(() {});
                        },
                        icon: const Icon(Icons.close),
                      )
                    : null,
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 28),

            // Sections heading
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Campus Sections',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF142B4D),
                  ),
                ),
                Text(
                  '${SampleData.sections.length} sections',
                  style: const TextStyle(
                    color: Color(0xFF7B8798),
                    fontSize: 12,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            // Section filters
            SizedBox(
              height: 45,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _SectionChip(
                    title: 'All',
                    selected: selectedSectionId == 'all',
                    onTap: () {
                      setState(() {
                        selectedSectionId = 'all';
                      });
                    },
                  ),
                  ...SampleData.sections.map((section) {
                    return _SectionChip(
                      title: section.name,
                      selected: selectedSectionId == section.id,
                      onTap: () {
                        setState(() {
                          selectedSectionId = section.id;
                        });
                      },
                    );
                  }),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // Locations heading
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Campus Locations',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF142B4D),
                  ),
                ),
                Text(
                  '${filteredLocations.length} found',
                  style: const TextStyle(
                    color: Color(0xFF7B8798),
                    fontSize: 12,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            if (filteredLocations.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 35),
                child: Column(
                  children: [
                    Icon(
                      Icons.search_off_rounded,
                      size: 45,
                      color: Color(0xFF9AA6B5),
                    ),
                    SizedBox(height: 12),
                    Text(
                      'No locations found',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'Try another search or section.',
                      style: TextStyle(color: Color(0xFF7B8798)),
                    ),
                  ],
                ),
              )
            else
              ...filteredLocations.map((location) {
                return _LocationCard(
                  location: location,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => LocationDetailsScreen(
                          location: location,
                        ),
                      ),
                    );
                  },
                );
              }),
          ],
        ),
      ),
    );
  }
}

class _SectionChip extends StatelessWidget {
  final String title;
  final bool selected;
  final VoidCallback onTap;

  const _SectionChip({
    required this.title,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 9),
      child: ChoiceChip(
        label: Text(title),
        selected: selected,
        onSelected: (_) => onTap(),
        selectedColor: const Color(0xFF3478F6),
        backgroundColor: Colors.white,
        labelStyle: TextStyle(
          color: selected ? Colors.white : const Color(0xFF142B4D),
          fontWeight: FontWeight.w600,
        ),
        side: BorderSide.none,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}

class _LocationCard extends StatelessWidget {
  final CampusLocation location;
  final VoidCallback onTap;

  const _LocationCard({
    required this.location,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(14),
        onTap: onTap,
        leading: Container(
          height: 48,
          width: 48,
          decoration: BoxDecoration(
            color: const Color(0xFF3478F6).withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(13),
          ),
          child: const Icon(
            Icons.location_on_rounded,
            color: Color(0xFF3478F6),
          ),
        ),
        title: Text(
          location.name,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF142B4D),
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text(
            '${location.building} • ${location.floor}',
            style: const TextStyle(fontSize: 12),
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios_rounded,
          size: 16,
          color: Color(0xFF3478F6),
        ),
      ),
    );
  }
}

class LocationDetailsScreen extends StatelessWidget {
  final CampusLocation location;

  const LocationDetailsScreen({
    super.key,
    required this.location,
  });

  @override
  Widget build(BuildContext context) {
    final CampusSection section = SampleData.sections.firstWhere(
      (section) => section.id == location.sectionId,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Location Details'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 170,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFE8F0FF),
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Icon(
                Icons.location_on_rounded,
                color: Color(0xFF3478F6),
                size: 75,
              ),
            ),

            const SizedBox(height: 25),

            Text(
              location.name,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0xFF142B4D),
              ),
            ),

            const SizedBox(height: 10),

            Text(
              location.description,
              style: const TextStyle(
                fontSize: 15,
                color: Color(0xFF7B8798),
              ),
            ),

            const SizedBox(height: 25),

            _DetailRow(
              icon: Icons.category_outlined,
              title: 'Section',
              value: section.name,
            ),
            _DetailRow(
              icon: Icons.business_outlined,
              title: 'Building',
              value: location.building,
            ),
            _DetailRow(
              icon: Icons.layers_outlined,
              title: 'Floor',
              value: location.floor,
            ),
            _DetailRow(
              icon: Icons.meeting_room_outlined,
              title: 'Room',
              value: location.roomNumber,
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 54,
              child: FilledButton.icon(
                onPressed: () {

  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => NavigationScreen(
        location: location,
      ),
    ),
  );
                },
                icon: const Icon(Icons.directions_rounded),
                label: const Text('Navigate to Location'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _DetailRow({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF3478F6)),
          const SizedBox(width: 14),
          SizedBox(
            width: 90,
            child: Text(
              title,
              style: const TextStyle(color: Color(0xFF7B8798)),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Color(0xFF142B4D),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
