class Run {
  String? id;
  String runWhere;
  String runPerson;
  int runDistance;

  Run({
    this.id,
    required this.runWhere,
    required this.runPerson,
    required this.runDistance,
  });

  factory Run.fromJson(Map<String, dynamic> json) {
    return Run(
      id: json['id']?.toString(),
      runWhere: json['runWhere'] ?? '',
      runPerson: json['runPerson'] ?? '',
      runDistance: json['runDistance'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "runWhere": runWhere,
      "runPerson": runPerson,
      "runDistance": runDistance,
    };
  }
}
