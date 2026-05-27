import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../domain/models/launch_model.dart';

class LaunchApiService {
  static const String _baseUrl = 'https://api.spacexdata.com/v4';

  Future<List<LaunchModel>> getUpcomingLaunches() async {
    final response = await http
        .get(Uri.parse('$_baseUrl/launches/upcoming'))
        .timeout(const Duration(seconds: 15));

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((json) => LaunchModel.fromJson(json)).toList();
    }
    throw Exception('Falha ao carregar lançamentos (${response.statusCode})');
  }

  Future<List<LaunchModel>> getPastLaunches({int limit = 10}) async {
    final response = await http
        .get(Uri.parse('$_baseUrl/launches/past'))
        .timeout(const Duration(seconds: 15));

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      final all = data.map((json) => LaunchModel.fromJson(json)).toList();
      // retorna os últimos `limit` lançamentos em ordem decrescente
      return all.reversed.take(limit).toList();
    }
    throw Exception('Falha ao carregar lançamentos passados (${response.statusCode})');
  }

  Future<LaunchModel> getLatestLaunch() async {
    final response = await http
        .get(Uri.parse('$_baseUrl/launches/latest'))
        .timeout(const Duration(seconds: 15));

    if (response.statusCode == 200) {
      return LaunchModel.fromJson(json.decode(response.body));
    }
    throw Exception('Falha ao carregar último lançamento (${response.statusCode})');
  }
}
