import 'package:cloud_firestore/cloud_firestore.dart';

class MissionModel {
  String? id;
  String? name;
  String? launchDate;
  String? status;
  String? description;
  String? rocketType;
  String? userId;

  MissionModel({
    this.id,
    this.name,
    this.launchDate,
    this.status,
    this.description,
    this.rocketType,
    this.userId,
  });

  MissionModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    launchDate = json['launchDate'];
    status = json['status'];
    description = json['description'];
    rocketType = json['rocketType'];
    userId = json['userId'];
  }

  factory MissionModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return MissionModel(
      id: doc.id,
      name: data['name'],
      launchDate: data['launchDate'],
      status: data['status'],
      description: data['description'],
      rocketType: data['rocketType'],
      userId: data['userId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'launchDate': launchDate,
      'status': status,
      'description': description,
      'rocketType': rocketType,
      'userId': userId,
    };
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'launchDate': launchDate,
      'status': status,
      'description': description,
      'rocketType': rocketType,
      'userId': userId,
    };
  }
}
