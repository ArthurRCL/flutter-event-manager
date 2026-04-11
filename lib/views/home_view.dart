import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/auth_controller.dart';
import '../controllers/event_controller.dart';
import '../widgets/event_card.dart';
import 'login_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    // Watch events from the controller
    final events = context.watch<EventController>().events;
    
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200.0,
            floating: false,
            pinned: true,
            backgroundColor: Theme.of(context).colorScheme.surface,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text(
                'ALT-EVENTS',
                style: TextStyle(
                  color: Color(0xFF00FFFF),
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFF261447),
                      Color(0xFF0D0221),
                    ],
                  ),
                ),
                child: Center(
                  child: Icon(
                    Icons.headphones,
                    size: 80,
                    color: Color(0xFFFF00FF).withAlpha(128),
                  ),
                ),
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.logout, color: Color(0xFFFF00FF)),
                onPressed: () {
                  context.read<AuthController>().logout();
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginView()),
                  );
                },
              ),
            ],
          ),
          SliverPadding(
            padding: const EdgeInsets.only(top: 24.0, bottom: 24.0),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  return EventCard(event: events[index]);
                },
                childCount: events.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
