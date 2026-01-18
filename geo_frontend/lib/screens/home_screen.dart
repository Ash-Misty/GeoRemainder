import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/api_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String userName = "User";
  String userEmail = "user@email.com";
  String profileUrl =
      "https://api.dicebear.com/7.x/adventurer/png?seed=animeUser";

  @override
  void initState() {
    super.initState();
    _loadUserProfile();
  }

  ///  Load User Profile 
  Future<void> _loadUserProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token') ?? '';

    if (token.isEmpty) return;

    try {
      final data = await ApiService.getProfile(token);

      
      print("Profile API response: $data");

      setState(() {
       
        userName = data['username'] ?? data['name'] ?? userName;
        userEmail = data['email'] ?? data['user_email'] ?? userEmail;
        profileUrl = data['profileUrl'] ?? data['profile_url'] ??
            "https://api.dicebear.com/7.x/adventurer/png?seed=animeUser";
      });
    } catch (e) {
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed to load profile: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FC),
      drawer: Drawer(
        backgroundColor: const Color(0xFFF5F8FC),
        child: Column(
          children: [
            _buildModernDrawerHeader(),
            const SizedBox(height: 10),
            _drawerTile(
              icon: Icons.home_rounded,
              title: "Home",
              color: Colors.blue,
              onTap: () => Navigator.pop(context),
            ),
            _drawerTile(
              icon: Icons.notifications_active_rounded,
              title: "Reminders",
              color: Colors.orange,
              onTap: () {},
            ),
            _drawerTile(
              icon: Icons.settings_rounded,
              title: "Settings",
              color: Colors.green,
              onTap: () {},
            ),
            const Spacer(),
            const Divider(indent: 20, endIndent: 20),
            _drawerTile(
              icon: Icons.logout_rounded,
              title: "Logout",
              color: Colors.red,
              onTap: () async {
                final prefs = await SharedPreferences.getInstance();
                await ApiService.logout(prefs.getString('token') ?? '');
                await prefs.remove('token');
                Navigator.pushReplacementNamed(context, '/login');
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF1E88E5), Color(0xFF42A5F5)],
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Builder(
                      builder: (context) => GestureDetector(
                        onTap: () => Scaffold.of(context).openDrawer(),
                        child: const Icon(Icons.menu, color: Colors.white),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "Hi, $userName!",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      "What do you need to remember today?",
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              _reminderCard(
                color: const Color(0xFFFF9800),
                icon: Icons.shopping_cart,
                title: "Buy Groceries",
                subtitle: "at Supermarket",
              ),
              _reminderCard(
                color: const Color(0xFF1E88E5),
                icon: Icons.call,
                title: "Call Lisa",
                subtitle: "when i reach College",
              ),
              _reminderCard(
                color: const Color(0xFF43A047),
                icon: Icons.home,
                title: "Submit Assignment",
                subtitle: "at Home",
              ),
              const SizedBox(height: 25),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _sectionTitle("Pending"),
                          _listTileSmall(
                              "Laundry", Icons.local_laundry_service),
                          _listTileSmall("Meet Sam", Icons.people),
                        ],
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _sectionTitle("Completed"),
                          _listTileSmall(
                            "Doctor",
                            Icons.local_hospital,
                            completed: true,
                          ),
                          _listTileSmall(
                            "Gym",
                            Icons.fitness_center,
                            completed: true,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // Drawer Header
  Widget _buildModernDrawerHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 60, left: 24, bottom: 30, right: 24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1E88E5), Color(0xFF1565C0)],
        ),
        borderRadius: BorderRadius.only(bottomRight: Radius.circular(50)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(3),
            decoration: const BoxDecoration(
              color: Colors.white24,
              shape: BoxShape.circle,
            ),
            child: CircleAvatar(
              radius: 40,
              backgroundColor: Colors.white,
              child: ClipOval(
                child: Image.network(
                  profileUrl,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            userName,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            userEmail,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  //  Drawer Tile 
  Widget _drawerTile({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      leading: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: color, size: 20),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      onTap: onTap,
    );
  }

  // Reminder Card 
  Widget _reminderCard({
    required Color color,
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      child: Container(
        height: 80,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            const SizedBox(width: 16),
            Icon(icon, color: Colors.white, size: 28),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  //  Section Title 
  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, left: 4),
      child: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }

  //  Small List Tile 
  Widget _listTileSmall(String title, IconData icon,
      {bool completed = false}) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 18,
            color: completed ? Colors.blue.shade300 : Colors.orange.shade400,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 13,
                color: completed ? Colors.grey : Colors.black87,
                decoration: completed ? TextDecoration.lineThrough : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
