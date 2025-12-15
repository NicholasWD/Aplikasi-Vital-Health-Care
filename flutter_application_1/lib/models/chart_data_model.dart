class ChartDataModel {
  final String value;
  final String date;

  ChartDataModel({
    required this.value,
    required this.date,
  });

  factory ChartDataModel.fromJson(Map<String, dynamic> json) {
    return ChartDataModel(
      value: json['value'].toString(),
      date: json['date'] ?? json['log_date'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'value': value,
      'date': date,
    };
  }
}
