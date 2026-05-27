import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_theme.dart';
import '../domain/models/mission_model.dart';
import 'view_models/home_view_model.dart';
import 'add_mission_screen.dart';
import 'widgets/status_badge.dart';

class MissionDetailScreen extends StatelessWidget {
  final MissionModel mission;

  const MissionDetailScreen({super.key, required this.mission});

  Future<void> _confirmDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Excluir Missão'),
        content: Text(
            'Deseja excluir a missão "${mission.name}"? Esta ação não pode ser desfeita.'),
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
      await context.read<HomeViewModel>().deleteMission(mission.id!);
      if (context.mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalhes da Missão'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: 'Editar',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    AddMissionScreen(missionToEdit: mission),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline,
                color: AppTheme.statusAbortada),
            tooltip: 'Excluir',
            onPressed: () => _confirmDelete(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 88,
                height: 88,
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.15),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppTheme.primaryColor.withOpacity(0.4),
                    width: 1.5,
                  ),
                ),
                child: const Icon(
                  Icons.rocket_launch,
                  size: 44,
                  color: AppTheme.primaryColor,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: Text(
                mission.name ?? 'Missão sem nome',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppTheme.textPrimary,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Center(child: StatusBadge(status: mission.status ?? 'Ativa')),
            const SizedBox(height: 32),
            _InfoRow(
              icon: Icons.calendar_today_outlined,
              label: 'Data de Lançamento',
              value: mission.launchDate ?? 'Não definida',
            ),
            const Divider(height: 24),
            _InfoRow(
              icon: Icons.local_fire_department_outlined,
              label: 'Foguete / Veículo',
              value: mission.rocketType?.isNotEmpty == true
                  ? mission.rocketType!
                  : 'Não informado',
            ),
            if (mission.description?.isNotEmpty == true) ...[
              const Divider(height: 24),
              _InfoRow(
                icon: Icons.notes_outlined,
                label: 'Descrição',
                value: mission.description!,
                multiLine: true,
              ),
            ],
            const Divider(height: 24),
            _InfoRow(
              icon: Icons.fingerprint,
              label: 'ID da Missão',
              value: mission.id ?? '--',
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool multiLine;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    this.multiLine = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment:
          multiLine ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      children: [
        Icon(icon, color: AppTheme.primaryColor, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: AppTheme.textSecondary,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  color: AppTheme.textPrimary,
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
