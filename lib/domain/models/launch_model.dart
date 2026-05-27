class LaunchModel {
  final String id;
  final String name;
  final String? dateUtc;
  final bool? success;
  final bool upcoming;
  final String? details;
  final int? flightNumber;
  final String? patchSmall;
  final String? webcast;

  LaunchModel({
    required this.id,
    required this.name,
    this.dateUtc,
    this.success,
    this.upcoming = false,
    this.details,
    this.flightNumber,
    this.patchSmall,
    this.webcast,
  });

  factory LaunchModel.fromJson(Map<String, dynamic> json) {
    return LaunchModel(
      id: json['id'] ?? '',
      name: json['name'] ?? 'Lançamento Desconhecido',
      dateUtc: json['date_utc'],
      success: json['success'],
      upcoming: json['upcoming'] ?? false,
      details: json['details'],
      flightNumber: json['flight_number'],
      patchSmall: json['links']?['patch']?['small'],
      webcast: json['links']?['webcast'],
    );
  }
}
