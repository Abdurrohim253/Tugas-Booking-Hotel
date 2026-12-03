class DashboardModel {
  final int totalUser;
  final int totalRuangan;
  final int totalBooking;
  final int ruanganTersedia;

  DashboardModel({
    required this.totalUser,
    required this.totalRuangan,
    required this.totalBooking,
    required this.ruanganTersedia,
  });

  factory DashboardModel.fromJson(Map<String, dynamic> json) {
    return DashboardModel(
      totalUser: _toInt(json['totalUser']),
      totalRuangan: _toInt(json['totalRuangan']),
      totalBooking: _toInt(json['totalBooking']),
      ruanganTersedia: _toInt(json['ruanganTersedia']),
    );
  }

  static int _toInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }
}
