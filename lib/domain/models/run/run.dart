class Run {
  final int? id;
  final String description;
  final int duration; // in seconds
  final double distance; // in km
  final int calories;
  final int heartRate; // BPM
  final String type; // 'Caminhada' or 'Corrida'
  final DateTime createdAt;

  Run({
    this.id,
    required this.description,
    required this.duration,
    required this.distance,
    required this.calories,
    required this.heartRate,
    required this.type,
    required this.createdAt,
  });

  String get formattedDuration {
    final minutes = duration ~/ 60;
    final seconds = duration % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  factory Run.fromMap(Map<String, dynamic> map) {
    return Run(
      id: map['id'],
      description: map['description'],
      duration: map['duration'],
      distance: map['distance'],
      calories: map['calories'],
      heartRate: map['heart_rate'],
      type: map['type'],
      createdAt: DateTime.parse(map['created_at']),
    );
  }
}
