import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_theme.dart';
import 'view_models/home_view_model.dart';
import 'view_models/launches_view_model.dart';
import 'widgets/mission_card.dart';
import 'widgets/loading_overlay.dart';
import 'add_mission_screen.dart';
import 'mission_detail_screen.dart';
import 'launches_screen.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  void _goToLogin() {
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    }
  }

  Future<void> _signOut() async {
    await context.read<HomeViewModel>().signOut();
    _goToLogin();
  }

  @override
  Widget build(BuildContext context) {
    final userEmail =
        context.watch<HomeViewModel>().currentUser?.email ?? 'Usuário';

    return Scaffold(
      appBar: AppBar(
        title: _selectedIndex == 0
            ? const Text('Minhas Missões')
            : const Text('Lançamentos SpaceX'),
        actions: [
          if (_selectedIndex == 0)
            IconButton(
              icon: const Icon(Icons.add_circle_outline),
              tooltip: 'Nova missão',
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AddMissionScreen()),
              ),
            ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.account_circle_outlined),
            onSelected: (value) {
              if (value == 'logout') _signOut();
            },
            itemBuilder: (_) => [
              PopupMenuItem(
                enabled: false,
                child: Text(
                  userEmail,
                  style: const TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ),
              const PopupMenuDivider(),
              const PopupMenuItem(
                value: 'logout',
                child: Row(
                  children: [
                    Icon(Icons.logout, size: 18),
                    SizedBox(width: 8),
                    Text('Sair'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: const [
          _MissionsTab(),
          LaunchesScreen(),
        ],
      ),
      floatingActionButton: _selectedIndex == 0
          ? FloatingActionButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AddMissionScreen()),
              ),
              tooltip: 'Nova missão',
              child: const Icon(Icons.add),
            )
          : null,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (i) => setState(() => _selectedIndex = i),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.rocket_launch_outlined),
            activeIcon: Icon(Icons.rocket_launch),
            label: 'Missões',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.public_outlined),
            activeIcon: Icon(Icons.public),
            label: 'SpaceX',
          ),
        ],
      ),
    );
  }
}

class _MissionsTab extends StatelessWidget {
  const _MissionsTab();

  Future<void> _confirmDelete(
      BuildContext context, String missionId, String missionName) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Excluir Missão'),
        content: Text('Excluir "$missionName"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.statusAbortada),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      await context.read<HomeViewModel>().deleteMission(missionId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.read<HomeViewModel>();

    return StreamBuilder(
      stream: viewModel.missionsStream,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const LoadingOverlay(message: 'Carregando missões...');
        }

        if (snapshot.hasError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.error_outline,
                      color: AppTheme.statusAbortada, size: 48),
                  const SizedBox(height: 12),
                  Text(
                    'Erro ao carregar missões:\n${snapshot.error}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: AppTheme.textSecondary),
                  ),
                ],
              ),
            ),
          );
        }

        final missions = snapshot.data ?? [];

        if (missions.isEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.rocket_launch_outlined,
                  size: 64,
                  color: AppTheme.primaryColor.withOpacity(0.3),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Nenhuma missão cadastrada',
                  style: TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Toque no + para criar sua primeira missão espacial.',
                  style: TextStyle(color: AppTheme.textSecondary, fontSize: 13),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          itemCount: missions.length,
          padding: const EdgeInsets.only(top: 8, bottom: 80),
          itemBuilder: (context, index) {
            final mission = missions[index];
            return MissionCard(
              mission: mission,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => MissionDetailScreen(mission: mission),
                ),
              ),
              onDelete: () => _confirmDelete(
                  context, mission.id!, mission.name ?? 'Missão'),
            );
          },
        );
      },
    );
  }
}
