import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../core/app_theme.dart';
import '../../domain/models/launch_model.dart';

class LaunchCard extends StatelessWidget {
  final LaunchModel launch;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;

  const LaunchCard({
    super.key,
    required this.launch,
    required this.isFavorite,
    required this.onToggleFavorite,
  });

  String _formatDate(String? dateUtc) {
    if (dateUtc == null) return 'Data não definida';
    try {
      final date = DateTime.parse(dateUtc).toLocal();
      return DateFormat('dd/MM/yyyy HH:mm', 'pt_BR').format(date);
    } catch (_) {
      return dateUtc;
    }
  }

  Color get _statusColor {
    if (launch.upcoming) return AppTheme.primaryColor;
    if (launch.success == true) return AppTheme.statusAtiva;
    if (launch.success == false) return AppTheme.statusAbortada;
    return AppTheme.textSecondary;
  }

  String get _statusLabel {
    if (launch.upcoming) return 'Programado';
    if (launch.success == true) return 'Sucesso';
    if (launch.success == false) return 'Falha';
    return 'Desconhecido';
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: AppTheme.surfaceColor,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppTheme.borderColor),
              ),
              child: launch.patchSmall != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        launch.patchSmall!,
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) => const Icon(
                          Icons.rocket,
                          color: AppTheme.primaryColor,
                        ),
                      ),
                    )
                  : const Icon(Icons.rocket, color: AppTheme.primaryColor),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      if (launch.flightNumber != null)
                        Text(
                          '#${launch.flightNumber}',
                          style: const TextStyle(
                            color: AppTheme.textSecondary,
                            fontSize: 11,
                          ),
                        ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: _statusColor.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                              color: _statusColor.withOpacity(0.4)),
                        ),
                        child: Text(
                          _statusLabel,
                          style: TextStyle(
                            color: _statusColor,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    launch.name,
                    style: const TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.access_time,
                          size: 12, color: AppTheme.textSecondary),
                      const SizedBox(width: 4),
                      Text(
                        _formatDate(launch.dateUtc),
                        style: const TextStyle(
                          color: AppTheme.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  if (launch.details != null && launch.details!.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      launch.details!,
                      style: const TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 12,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 4),
            IconButton(
              icon: Icon(
                isFavorite ? Icons.star : Icons.star_border,
                color: isFavorite ? Colors.amber : AppTheme.textSecondary,
              ),
              onPressed: onToggleFavorite,
              tooltip: isFavorite ? 'Remover favorito' : 'Favoritar',
            ),
          ],
        ),
      ),
    );
  }
}
