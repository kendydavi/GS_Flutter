import 'package:flutter/material.dart';
import '../../core/app_theme.dart';

class StatusBadge extends StatelessWidget {
  final String status;

  const StatusBadge({super.key, required this.status});

  Color get _color {
    switch (status) {
      case 'Ativa':
        return AppTheme.statusAtiva;
      case 'Concluída':
        return AppTheme.statusConcluida;
      case 'Abortada':
        return AppTheme.statusAbortada;
      default:
        return AppTheme.textSecondary;
    }
  }

  IconData get _icon {
    switch (status) {
      case 'Ativa':
        return Icons.rocket_launch;
      case 'Concluída':
        return Icons.check_circle;
      case 'Abortada':
        return Icons.cancel;
      default:
        return Icons.help_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: _color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _color.withOpacity(0.5)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(_icon, size: 12, color: _color),
          const SizedBox(width: 4),
          Text(
            status,
            style: TextStyle(
              color: _color,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
