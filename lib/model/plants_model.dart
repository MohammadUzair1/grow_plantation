class PlantsModel {
  final double lat;
  final double lng;
  final String specie;
  final String healthStatus;
  final String date;
  final String comments;
  final String growthStage;
  final String image;
  final String lastUpdatedBy;
  final String uid;

  PlantsModel({
    required this.lat,
    required this.lng,
    required this.specie,
    required this.healthStatus,
    required this.date,
    required this.comments,
    required this.growthStage,
    required this.image,
    required this.lastUpdatedBy,
    required this.uid,
  });

  factory PlantsModel.fromMap(Map<String, dynamic> map) {
    return PlantsModel(
        lat: map['lat'],
        lng: map['lng'],
        specie: map['specie'],
        healthStatus: map['health_status'],
        date: map['date'],
        comments: map['comments'],
        growthStage: map['growth_stage'],
        uid: map['uid'],
        image: map['image'],
        lastUpdatedBy: map['last_updated_by']);
  }
}
