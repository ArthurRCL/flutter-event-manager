import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/auth_controller.dart';
import '../views/login_view.dart';
import 'glass_container.dart';

class Sidebar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int>? onItemSelected;

  const Sidebar({
    super.key,
    this.selectedIndex = 0,
    this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    final profile = context.watch<AuthController>().profile;

    return GlassContainer(
      width: 250,
      margin: const EdgeInsets.all(16.0),
      padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Profile Section
          InkWell(
            onTap: () {
              if (onItemSelected != null) onItemSelected!(2);
            },
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 20,
                  backgroundColor: Color(0xFF424242),
                  child: Icon(Icons.person, color: Colors.white),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        profile?.name ?? 'Admin User',
                        style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        profile?.email ?? 'admin@indieevents.com',
                        style: const TextStyle(fontSize: 12, color: Colors.white54),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          const Divider(color: Color(0xFF424242)),
          const SizedBox(height: 16),
          // Links
          ListTile(
            leading: const Icon(Icons.event),
            title: const Text('Eventos'),
            selected: selectedIndex == 0,
            selectedColor: Theme.of(context).primaryColor,
            selectedTileColor: Colors.white.withAlpha(10),
            iconColor: Colors.white54,
            textColor: Colors.white54,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            onTap: () {
              if (onItemSelected != null) onItemSelected!(0);
            },
          ),
          ListTile(
            leading: const Icon(Icons.history),
            title: const Text('Histórico'),
            selected: selectedIndex == 1,
            selectedColor: Theme.of(context).primaryColor,
            selectedTileColor: Colors.white.withAlpha(10),
            iconColor: Colors.white54,
            textColor: Colors.white54,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            onTap: () {
              if (onItemSelected != null) onItemSelected!(1);
            },
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Perfil'),
            selected: selectedIndex == 2,
            selectedColor: Theme.of(context).primaryColor,
            selectedTileColor: Colors.white.withAlpha(10),
            iconColor: Colors.white54,
            textColor: Colors.white54,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            onTap: () {
              if (onItemSelected != null) onItemSelected!(2);
            },
          ),
          const SizedBox(height: 16),
          const Divider(color: Color(0xFF424242)),
          const SizedBox(height: 32),
          // Analytics
          const Text(
            'ANALYTICS',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
              color: Colors.white54,
            ),
          ),
          const SizedBox(height: 16),
          _buildAnalyticsItem('Total de Eventos', '12'),
          const SizedBox(height: 12),
          _buildAnalyticsItem('Engajamento', '8.5k'),
          
          const Spacer(),
          // Logout
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.redAccent),
            title: const Text('Sair', style: TextStyle(color: Colors.redAccent)),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            onTap: () {
              context.read<AuthController>().logout();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginView()),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAnalyticsItem(String label, String value) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(5),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFF333333)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 13, color: Colors.white70)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        ],
      ),
    );
  }
}
