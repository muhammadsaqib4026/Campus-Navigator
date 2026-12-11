import 'package:material_ui/material_ui.dart';
import 'screens/admin/admin_dashboard.dart';
import 'screens/visitor/visitor_home.dart';
import 'services/storage_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await StorageService.loadData();

  runApp(const CampusNavigatorApp());
}

class AppColors {
  static const navy = Color(0xFF142B4D);
  static const blue = Color(0xFF3478F6);
  static const background = Color(0xFFF5F7FB);
  static const textDark = Color(0xFF172B4D);
  static const textGrey = Color(0xFF7B8798);
}

class CampusNavigatorApp extends StatelessWidget {
  const CampusNavigatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Campus Navigator',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.blue,
          primary: AppColors.blue,
        ),
        fontFamily: 'Roboto',
      ),
      home: const RoleSelectionScreen(),
    );
  }
}

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
  child: SingleChildScrollView(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 35),

              Container(
                height: 58,
                width: 58,
                decoration: BoxDecoration(
                  color: AppColors.navy,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(
                  Icons.explore_rounded,
                  color: Colors.white,
                  size: 32,
                ),
              ),

              const SizedBox(height: 35),

              const Text(
                'CAMPUS NAVIGATOR',
                style: TextStyle(
                  color: AppColors.blue,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                  fontSize: 12,
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                'Find your way\naround campus.',
                style: TextStyle(
                  color: AppColors.navy,
                  fontSize: 34,
                  height: 1.2,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 14),

              const Text(
                'Navigate buildings, discover facilities, '
                'and find your destination with ease.',
                style: TextStyle(
                  color: AppColors.textGrey,
                  fontSize: 15,
                  height: 1.6,
                ),
              ),

              const SizedBox(height: 35),

              const Text(
                'GET STARTED',
                style: TextStyle(
                  color: AppColors.textGrey,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),

              const SizedBox(height: 16),

              _RoleCard(
                title: 'Student / Visitor',
                subtitle: 'Explore campus and find locations',
                icon: Icons.school_rounded,
onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const VisitorHomeScreen(),
    ),
  );
},
              ),

              const SizedBox(height: 14),

              _RoleCard(
                title: 'Administrator',
                subtitle: 'Manage sections, locations and routes',
                icon: Icons.admin_panel_settings_rounded,
onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const AdminDashboard(),
    ),
  );
},
              ),

              const SizedBox(height: 24),

              const Center(
                child: Text(
                  'CAMPUS NAVIGATOR  •  2026',
                  style: TextStyle(
                    color: AppColors.textGrey,
                    fontSize: 11,
                    letterSpacing: 1,
                  ),
                ),
              ),

              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    ));
  }


}

class _RoleCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const _RoleCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Container(
                height: 52,
                width: 52,
                decoration: BoxDecoration(
                  color: AppColors.blue.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(
                  icon,
                  color: AppColors.blue,
                  size: 27,
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: AppColors.navy,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: AppColors.textGrey,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),

              const Icon(
                Icons.arrow_forward_ios_rounded,
                color: AppColors.blue,
                size: 17,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
