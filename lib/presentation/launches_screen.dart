import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_theme.dart';
import 'view_models/launches_view_model.dart';
import 'widgets/launch_card.dart';
import 'widgets/loading_overlay.dart';

class LaunchesScreen extends StatefulWidget {
  const LaunchesScreen({super.key});

  @override
  State<LaunchesScreen> createState() => _LaunchesScreenState();
}

class _LaunchesScreenState extends State<LaunchesScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<LaunchesViewModel>().loadUpcomingLaunches();
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<LaunchesViewModel>();

    return Column(
      children: [
        _TabSelector(
          showingUpcoming: viewModel.showingUpcoming,
          onUpcomingTap: () =>
              context.read<LaunchesViewModel>().loadUpcomingLaunches(),
          onPastTap: () =>
              context.read<LaunchesViewModel>().loadPastLaunches(),
        ),
        Expanded(child: _buildBody(viewModel)),
      ],
    );
  }

  Widget _buildBody(LaunchesViewModel viewModel) {
    switch (viewModel.state) {
      case LaunchState.initial:
        return const Center(
          child: Text(
            'Selecione uma categoria para carregar lançamentos.',
            style: TextStyle(color: AppTheme.textSecondary),
            textAlign: TextAlign.center,
          ),
        );

      case LaunchState.loading:
        return const LoadingOverlay(message: 'Carregando lançamentos SpaceX...');

      case LaunchState.error:
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.wifi_off, color: AppTheme.statusAbortada, size: 48),
                const SizedBox(height: 16),
                const Text(
                  'Falha ao carregar dados',
                  style: TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                Text(
                  viewModel.errorMessage,
                  style: const TextStyle(color: AppTheme.textSecondary),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: () => viewModel.showingUpcoming
                      ? context.read<LaunchesViewModel>().loadUpcomingLaunches()
                      : context.read<LaunchesViewModel>().loadPastLaunches(),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Tentar novamente'),
                ),
              ],
            ),
          ),
        );

      case LaunchState.success:
        if (viewModel.launches.isEmpty) {
          return const Center(
            child: Text(
              'Nenhum lançamento encontrado.',
              style: TextStyle(color: AppTheme.textSecondary),
            ),
          );
        }
        return ListView.builder(
          itemCount: viewModel.launches.length,
          padding: const EdgeInsets.only(bottom: 16),
          itemBuilder: (context, index) {
            final launch = viewModel.launches[index];
            return LaunchCard(
              launch: launch,
              isFavorite: viewModel.isFavorite(launch.id),
              onToggleFavorite: () => viewModel.toggleFavorite(launch.id),
            );
          },
        );
    }
  }
}

class _TabSelector extends StatelessWidget {
  final bool showingUpcoming;
  final VoidCallback onUpcomingTap;
  final VoidCallback onPastTap;

  const _TabSelector({
    required this.showingUpcoming,
    required this.onUpcomingTap,
    required this.onPastTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          _Tab(
            label: 'Próximos',
            icon: Icons.schedule,
            isSelected: showingUpcoming,
            onTap: onUpcomingTap,
          ),
          _Tab(
            label: 'Passados',
            icon: Icons.history,
            isSelected: !showingUpcoming,
            onTap: onPastTap,
          ),
        ],
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _Tab({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? AppTheme.primaryColor : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon,
                  size: 16,
                  color: isSelected
                      ? Colors.white
                      : AppTheme.textSecondary),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  color: isSelected ? Colors.white : AppTheme.textSecondary,
                  fontWeight:
                      isSelected ? FontWeight.w600 : FontWeight.normal,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
