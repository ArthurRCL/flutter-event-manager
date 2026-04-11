import 'package:flutter/material.dart';
import '../widgets/sidebar.dart';
import 'event_list_view.dart';
import 'history_view.dart';
import 'profile_view.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    // Close drawer if on mobile
    if (MediaQuery.of(context).size.width <= 800) {
      Navigator.pop(context);
    }
  }

  Widget _getSelectedContent() {
    switch (_selectedIndex) {
      case 0:
        return const EventListView();
      case 1:
        return const HistoryView();
      case 2:
        return const ProfileView();
      default:
        return const EventListView();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth > 800) {
              // Desktop layout
              return Row(
                children: [
                  Sidebar(
                    selectedIndex: _selectedIndex,
                    onItemSelected: _onItemTapped,
                  ),
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.only(top: 16, right: 16, bottom: 16),
                      child: _getSelectedContent(),
                    ),
                  ),
                ],
              );
            } else {
              // Mobile layout
              return Column(
                children: [
                  AppBar(
                    title: const Text('IndieEvents'),
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: _getSelectedContent(),
                    ),
                  ),
                ],
              );
            }
          },
        ),
      ),
      drawer: MediaQuery.of(context).size.width <= 800
          ? Drawer(
              backgroundColor: Colors.transparent,
              elevation: 0,
              child: Sidebar(
                selectedIndex: _selectedIndex,
                onItemSelected: _onItemTapped,
              ),
            )
          : null,
    );
  }
}
