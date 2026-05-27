import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../domain/models/mission_model.dart';
import 'view_models/home_view_model.dart';
import 'widgets/app_text_field.dart';
import 'widgets/app_button.dart';

class AddMissionScreen extends StatefulWidget {
  final MissionModel? missionToEdit;

  const AddMissionScreen({super.key, this.missionToEdit});

  @override
  State<AddMissionScreen> createState() => _AddMissionScreenState();
}

class _AddMissionScreenState extends State<AddMissionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _launchDateController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _rocketTypeController = TextEditingController();

  String _status = 'Ativa';
  bool _isLoading = false;

  bool get _isEditing => widget.missionToEdit != null;

  @override
  void initState() {
    super.initState();
    if (_isEditing) {
      final m = widget.missionToEdit!;
      _nameController.text = m.name ?? '';
      _launchDateController.text = m.launchDate ?? '';
      _descriptionController.text = m.description ?? '';
      _rocketTypeController.text = m.rocketType ?? '';
      _status = m.status ?? 'Ativa';
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _launchDateController.dispose();
    _descriptionController.dispose();
    _rocketTypeController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _launchDateController.text =
            DateFormat('dd/MM/yyyy').format(picked);
      });
    }
  }

  Future<void> _saveMission() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    final viewModel = context.read<HomeViewModel>();

    try {
      final mission = MissionModel(
        id: widget.missionToEdit?.id,
        name: _nameController.text.trim(),
        launchDate: _launchDateController.text,
        status: _status,
        description: _descriptionController.text.trim(),
        rocketType: _rocketTypeController.text.trim(),
      );

      if (_isEditing) {
        await viewModel.updateMission(mission);
      } else {
        await viewModel.addMission(mission);
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_isEditing
                ? 'Missão atualizada com sucesso!'
                : 'Missão cadastrada com sucesso!'),
          ),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro ao salvar missão: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Editar Missão' : 'Nova Missão'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppTextField(
                  controller: _nameController,
                  label: 'Nome da Missão',
                  prefixIcon: Icons.rocket_launch_outlined,
                  enabled: !_isLoading,
                  validator: (v) =>
                      (v == null || v.isEmpty) ? 'Informe o nome' : null,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  controller: _rocketTypeController,
                  label: 'Foguete / Veículo',
                  prefixIcon: Icons.local_fire_department_outlined,
                  enabled: !_isLoading,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  controller: _launchDateController,
                  label: 'Data de Lançamento',
                  prefixIcon: Icons.calendar_today_outlined,
                  readOnly: true,
                  onTap: _selectDate,
                  suffixIcon: const Icon(Icons.calendar_today),
                  validator: (v) =>
                      (v == null || v.isEmpty) ? 'Selecione a data' : null,
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  value: _status,
                  decoration: const InputDecoration(
                    labelText: 'Status',
                    prefixIcon: Icon(Icons.flag_outlined),
                  ),
                  items: ['Ativa', 'Concluída', 'Abortada']
                      .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                      .toList(),
                  onChanged: _isLoading
                      ? null
                      : (v) => setState(() => _status = v!),
                ),
                const SizedBox(height: 16),
                AppTextField(
                  controller: _descriptionController,
                  label: 'Descrição',
                  prefixIcon: Icons.notes_outlined,
                  maxLines: 3,
                  enabled: !_isLoading,
                ),
                const SizedBox(height: 28),
                AppButton(
                  label: _isEditing ? 'Salvar Alterações' : 'Cadastrar Missão',
                  onPressed: _isLoading ? null : _saveMission,
                  isLoading: _isLoading,
                  icon: _isEditing ? Icons.save_outlined : Icons.add_circle_outline,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
