
import 'package:material_ui/material_ui.dart';
import 'manage_routes.dart';
import 'manage_sections.dart';
import 'manage_locations.dart';
import '../../data/sample_data.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  static const Color navy = Color(0xFF142B4D);
  static const Color blue = Color(0xFF3478F6);
  static const Color background = Color(0xFFF5F7FB);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        title: const Text('Admin Dashboard'),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome, Administrator',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: navy,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Manage your campus information',
              style: TextStyle(color: Colors.grey, fontSize: 15),
            ),
            const SizedBox(height: 25),

            Row(
              children: [
                Expanded(
                  child: _StatCard(
                    title: 'Sections',
                    count: SampleData.sections.length.toString(),
                    icon: Icons.apartment,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: _StatCard(
                    title: 'Locations',
                    count: SampleData.locations.length.toString(),
                    icon: Icons.location_on,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            const Text(
              'Campus Management',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: navy,
              ),
            ),
            const SizedBox(height: 15),

            _ManagementCard(
              icon: Icons.category,
              title: 'Manage Sections',
              subtitle: 'Add, rename and delete campus sections',
onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const ManageSectionsScreen(),
    ),
  );
},
            ),

            _ManagementCard(
              icon: Icons.place,
              title: 'Manage Locations',
              subtitle: 'Add, edit and delete campus locations',
onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const ManageLocationsScreen(),
    ),
  );
},
            ),

            _ManagementCard(
              icon: Icons.route,
              title: 'Manage Routes',
              subtitle: 'Configure navigation routes and waypoints',
onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const ManageRoutesScreen(),
    ),
  );
},
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String count;
  final IconData icon;

  const _StatCard({
    required this.title,
    required this.count,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: AdminDashboard.blue, size: 28),
            const SizedBox(height: 15),
            Text(
              count,
              style: const TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
                color: AdminDashboard.navy,
              ),
            ),
            Text(title, style: const TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}

class _ManagementCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _ManagementCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.all(15),
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFEAF1FF),
          child: Icon(icon, color: AdminDashboard.blue),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}
