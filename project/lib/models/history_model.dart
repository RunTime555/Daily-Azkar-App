class HistoryModel {
  final String date;
  final int count;

  HistoryModel({required this.date, required this.count});

  factory HistoryModel.fromJson(Map<String, dynamic> json) {
    return HistoryModel(
      date: json["date"] ?? "",
      count: json["count"] ?? 0,
    );
  }
}
